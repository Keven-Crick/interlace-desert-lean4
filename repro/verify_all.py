#!/usr/bin/env python3
"""Verification of this archive: the three packages and the companion projects circle-sharp, chain-ceiling and nine-ceiling, each as its own Lake project,
and the Extras target of stabilizer-half-law, compiled on its own; no two projects are ever imported into one Lean environment
(they share fully qualified names). Python 3 standard library only; Lean 4.37.0 with Lake.

  python3 repro/verify_all.py [--lean-prefix DIR] [--out result.json] [--only NAME,NAME,...]

NAME is one of graph-state-rigidity, stabilizer-rigidity, stabilizer-half-law, circle-sharp, chain-ceiling, nine-ceiling, extras
(default: all seven). --phases build,axioms,statements,leanchecker (default: all four) selects the per-target checks.
Every Lean / Lake / leanchecker child runs with LEAN_NUM_THREADS=1 (one module at a time, one thread each).
Steps 0 and 1 always run in full; steps 3 to 6 run for the selected targets.

Checks, in temporary copies (the archive itself is never modified):
  1. SHA256SUMS at the archive root; packages/graph-state-rigidity/SHA256SUMS; packages/circle-sharp/SHA256SUMS; packages/chain-ceiling/SHA256SUMS; packages/nine-ceiling/SHA256SUMS; and the
     original checksum lines of the stabilizer-rigidity and stabilizer-half-law files (repro/stabilizer-rigidity.SHA256SUMS,
     repro/stabilizer-half-law.SHA256SUMS, which include Extras/).
  2. Source scan of every .lean file: no sorry/admit/axiom/native_decide/implemented_by/extern/unsafe/opaque/
     partial def/run_cmd/#eval in proofs; each statement file contains exactly its number of placeholder stubs.
  3. lake build of GraphStateRigidity.Solution, StabilizerRigidity.Solution and StabilizerHalfLaw.Solution, each in its own
     temporary copy; lake build of CircleSharp in a temporary copy beside an unmodified copy of packages/graph-state-rigidity
     (its required package); lake build of ChainCeiling in a temporary copy beside an unmodified copy of
     packages/stabilizer-rigidity placed under the directory name StabilizerRigidity-Lean437 (the path its lakefile.toml requires;
     no file of either package is edited); lake build of NineCeiling in a temporary copy beside an unmodified copy of
     packages/stabilizer-half-law placed under the directory name StabilizerHalfLaw (the path its lakefile.toml requires);
     lean -o of Extras/Ternary.lean (Init only) in a temporary copy of Extras/: exit 0, no warnings
     or errors.
  4. #print axioms for all 120 declarations (19 InterlaceDesert + 48 GraphStateRigidity + 26 StabilizerRigidity +
     9 StabilizerHalfLaw + 2 CircleSharp + 6 ChainCeiling + 7 NineCeiling + 3 Extras): only propext, Classical.choice, Quot.sound. For CircleSharp also
     type-checked examples tying circle_sharp_seven and circle_sharp_all to GraphStateRigidity.circle_separation and
     circle_state.
  5. Statement identity: with pp.all, the type of every declaration in the solution environment equals its type in
     the corresponding self-contained statement file (repro/challenges/InterlaceDesert-Challenge.lean,
     repro/challenges/GraphStateRigidity-Challenge.lean, packages/stabilizer-rigidity/StabilizerRigidity/Challenge.lean,
     packages/stabilizer-half-law/StabilizerHalfLaw/Challenge.lean, repro/challenges/CircleSharp-Challenge.lean,
     repro/challenges/StabilizerHalfLaw-Extras-Challenge.lean, repro/challenges/ChainCeiling-Challenge.lean, repro/challenges/NineCeiling-Challenge.lean).
  6. leanchecker --fresh on each solution module (CircleSharp.All, which imports CircleSharp.Witness; ChainCeiling; NineCeiling; Extras.Ternary), in its own project.
  0. Before all of this, a fail-closed content gate over every file of the archive (no infrastructure or bookkeeping strings)
     and a strict check of .zenodo.json (exactly eight keys; license apache-2.0).
Exit 0 when every check passes, 1 otherwise."""
import hashlib, json, os, re, shutil, subprocess, sys, tempfile, time
from pathlib import Path
ROOT = Path(__file__).resolve().parent.parent
ARGS = sys.argv[1:]
def arg(k, d=None):
    return ARGS[ARGS.index(k) + 1] if k in ARGS else d
PREFIX = arg("--lean-prefix"); OUT = arg("--out", "verify_all.json")
ALL = ["graph-state-rigidity", "stabilizer-rigidity", "stabilizer-half-law", "circle-sharp", "chain-ceiling", "nine-ceiling", "extras"]
ONLY = [x for x in arg("--only", ",".join(ALL)).split(",") if x]
PHASES = [x for x in arg("--phases", "build,axioms,statements,leanchecker").split(",") if x]
# one-worker cap: Lake 4.37 has no job-count option; LEAN_NUM_THREADS=1 makes it build one module at a time (and each lean single-threaded)
os.environ["LEAN_NUM_THREADS"] = "1"
PKGS = [
    dict(name="graph-state-rigidity", solution="GraphStateRigidity.Solution", imports=["InterlaceDesert.Solution", "GraphStateRigidity.Solution"],
         sets=[("InterlaceDesert", None, "repro/challenges/InterlaceDesert-Challenge.lean", 19),
               ("GraphStateRigidity", None, "repro/challenges/GraphStateRigidity-Challenge.lean", 48)]),
    dict(name="stabilizer-rigidity", solution="StabilizerRigidity.Solution", imports=["StabilizerRigidity.Solution"],
         sets=[("StabilizerRigidity", None, "packages/stabilizer-rigidity/StabilizerRigidity/Challenge.lean", 26)]),
    dict(name="stabilizer-half-law", solution="StabilizerHalfLaw.Solution", imports=["StabilizerHalfLaw.Solution"],
         sets=[("StabilizerHalfLaw", None, "packages/stabilizer-half-law/StabilizerHalfLaw/Challenge.lean", 9)]),
    dict(name="circle-sharp", solution="CircleSharp.All", target="CircleSharp", imports=["CircleSharp"], beside="graph-state-rigidity",
         sets=[("CircleSharp", None, "repro/challenges/CircleSharp-Challenge.lean", 2)], lake_chal=True,
         extra_axioms=["CircleSharp.circle_twin", "CircleSharp.circle", "CircleSharp.count", "CircleSharp.high3"],
         ties="""open InterlaceDesert GraphStateRigidity
example : ∀ G : Graph, Circle G → High G 3 → 16 * c G 0 ≤ 5 * 2^n G := circle_separation
example : ∃ G : Graph, Circle G ∧ High G 3 ∧ 16 * c G 0 = 5 * 2^n G :=
  let ⟨G, _, h1, h2, h3⟩ := CircleSharp.circle_sharp_seven; ⟨G, h1, h2, h3⟩
example : ∀ m, 7 ≤ m → ∃ G : Graph, n G = m ∧ Circle G ∧ High G 3 ∧ 16 * c G 0 = 5 * 2^n G := CircleSharp.circle_sharp_all
example : ∀ G : Graph, 7 ≤ n G → Circle G → Seen G 3 → free G ≤ 40 * 2^(n G-7) := circle_state
example : ∃ G : Graph, 7 ≤ n G ∧ Circle G ∧ Seen G 3 ∧ free G = 40 * 2^(n G - 7) :=
  ⟨CircleSharp.g, by decide, CircleSharp.circle, (seen_iff _ 3).mpr CircleSharp.high3, by rw [free_eq, CircleSharp.count]; decide⟩
"""),
    dict(name="chain-ceiling", solution="ChainCeiling", target="ChainCeiling", imports=["ChainCeiling"], beside="stabilizer-rigidity",
         beside_as="StabilizerRigidity-Lean437", sets=[("ChainCeiling", None, "repro/challenges/ChainCeiling-Challenge.lean", 6)], lake_chal=True),
    dict(name="nine-ceiling", solution="NineCeiling", target="NineCeiling", imports=["NineCeiling"], beside="stabilizer-half-law",
         beside_as="StabilizerHalfLaw", sets=[("NineCeiling", "nineValue graph_nine scaled_nine nine_law nine_sharp nine_not_lower graph_eight_again", "repro/challenges/NineCeiling-Challenge.lean", 7)], lake_chal=True),
    dict(name="extras", solution="Extras.Ternary", source="packages/stabilizer-half-law/Extras", imports=["Extras.Ternary"],
         sets=[("StabilizerHalfLaw", "signed_examples binary_gap lc_changes_two_axes", "repro/challenges/StabilizerHalfLaw-Extras-Challenge.lean", 3)])]
PKGS = [p for p in PKGS if p["name"] in ONLY]
FORBID = [r"(?<!\.)\bsorry\b", r"\badmit\b", r"^\s*axiom\b", r"\bnative_decide\b", r"decide\s*\+native", r"\bimplemented_by\b",
          r"\bextern\b", r"\bunsafe\b", r"\bopaque\b", r"\bpartial\s+def\b", r"\brun_cmd\b", r"#eval\b", r"ofReduceBool", r"\bdebug\."]
STD = {"propext", "Classical.choice", "Quot.sound"}
# --- fail-closed content gate (shared text; patterns assembled from fragments so this file does not match itself) ---
import re as _re, json as _json
_CS = ["Quant" + "_Lab", "Research" + "_Lab", "QL" + "-1", "RE" + "-1", "exp" + "-", "POS" + "-"]
_CI = ["que" + "ue", "lab" + "copy", "hand" + "overs", "external" + "-intake", "the-hi" + "ve", "think" + "station", "unity" + "-relay"]
_WB = ["m" + "si", "o" + "vh", "hi" + "ve", "ac" + "er", "sp" + "ark"]
_ZKEYS = ["title", "upload_type", "publication_type", "description", "creators", "keywords", "license", "access_right"]
def content_hits(name, data):
    t = data.decode("utf-8", "replace"); hits = []
    for p in _CS:
        if p in t: hits.append((name, p))
    lo = t.lower()
    for p in _CI:
        if p in lo: hits.append((name, p))
    for p in _WB:
        if _re.search(r"(?i)(?<![A-Za-z0-9])" + p + r"(?![A-Za-z0-9])", t): hits.append((name, p))
    return hits
def zenodo_problems(data):
    try: z = _json.loads(data)
    except Exception as e: return ["not JSON: %r" % e]
    p = []
    if not isinstance(z, dict) or sorted(z) != sorted(_ZKEYS): p.append("keys %s" % (sorted(z) if isinstance(z, dict) else type(z)))
    else:
        if z["license"] != "apache-2.0": p.append("license")
        if z["access_right"] != "open": p.append("access_right")
        if z["upload_type"] != "publication": p.append("upload_type")
        c = z["creators"]
        if not (isinstance(c, list) and len(c) == 1 and c[0].get("name") == "Crick, Keven" and c[0].get("orcid") == "0009-0005-1705-5205"): p.append("creators")
    return p
# --- end gate ---
R = {"checks": {}, "ok": True}
def note(k, ok, **kw):
    R["checks"][k] = dict(kw, ok=bool(ok)); R["ok"] &= bool(ok)
def sha(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def sums(base, listing):
    bad = []
    for line in Path(listing).read_text().splitlines():
        if line.strip() and not line.startswith("#"):
            h, n = line.split(None, 1); n = n.lstrip("*")
            if not (base / n).is_file() or sha(base / n) != h: bad.append(n)
    return bad
def strip(src):
    src = re.sub(r"/-.*?-/", "", src, flags=re.S); src = re.sub(r"--[^\n]*", "", src)
    return re.sub(r'"(?:\\.|[^"\\])*"', '""', src)
def tool(t): return str(Path(PREFIX) / "bin" / t) if PREFIX else shutil.which(t)
def run(cmd, cwd, timeout=1500):
    t = time.monotonic(); p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=timeout)
    return p.returncode, p.stdout + p.stderr, round(time.monotonic() - t, 2)
def names_of(comp_ns, listed, chal):
    if listed: return ["%s.%s" % (comp_ns, x) for x in listed.split()]
    src = strip(Path(ROOT / chal).read_text())
    return ["%s.%s" % (comp_ns, m) for m in re.findall(r"^theorem\s+(\S+)", src, flags=re.M)]
def probe_types(lines_out):
    got, cur = {}, None
    for line in lines_out.splitlines():
        m = re.match(r"^@@ (\S+)$", line)
        if m: cur = m.group(1); got[cur] = []; continue
        if line.startswith("@@END"): cur = None; continue
        if cur is not None and not re.match(r"^\S+:\d+:\d+: warning", line): got[cur].append(line)
    return {k: "\n".join(v).strip() for k, v in got.items()}
def check_block(names):
    return "set_option pp.all true\nset_option format.width 100000\n" + "".join(
        '#print "@@ %s"\n#check @%s\n#print "@@END"\n' % (n, n) for n in names)
try:
    T0 = time.monotonic()
    hits = [h for f in sorted(ROOT.rglob("*")) if f.is_file() for h in content_hits(str(f.relative_to(ROOT)), f.read_bytes())]
    note("content_gate", not hits, hits=hits[:50])
    zp = zenodo_problems((ROOT / ".zenodo.json").read_bytes()); note("zenodo_strict", not zp, problems=zp)
    if hits or zp: raise SystemExit
    note("root_sums", not sums(ROOT, ROOT / "SHA256SUMS"), bad=sums(ROOT, ROOT / "SHA256SUMS"))
    g = ROOT / "packages/graph-state-rigidity"; note("gsr_package_sums", not sums(g, g / "SHA256SUMS"))
    s = ROOT / "packages/stabilizer-rigidity"; note("stab_original_sums", not sums(s, ROOT / "repro/stabilizer-rigidity.SHA256SUMS"))
    s = ROOT / "packages/stabilizer-half-law"; note("halflaw_original_sums", not sums(s, ROOT / "repro/stabilizer-half-law.SHA256SUMS"))
    c = ROOT / "packages/circle-sharp"; note("circle_package_sums", not sums(c, c / "SHA256SUMS"))
    c = ROOT / "packages/chain-ceiling"; note("chain_package_sums", not sums(c, c / "SHA256SUMS"))
    c = ROOT / "packages/nine-ceiling"; note("nine_package_sums", not sums(c, c / "SHA256SUMS"))
    note("phases", PHASES and all(x in ("build", "axioms", "statements", "leanchecker") for x in PHASES) and "build" in PHASES, phases=PHASES)
    note("only", ONLY and all(x in ALL for x in ONLY), only=ONLY)
    chal_files = {"repro/challenges/InterlaceDesert-Challenge.lean", "repro/challenges/GraphStateRigidity-Challenge.lean",
                  "packages/stabilizer-rigidity/StabilizerRigidity/Challenge.lean", "packages/stabilizer-half-law/StabilizerHalfLaw/Challenge.lean",
                  "repro/challenges/CircleSharp-Challenge.lean", "repro/challenges/StabilizerHalfLaw-Extras-Challenge.lean",
                  "repro/challenges/ChainCeiling-Challenge.lean", "repro/challenges/NineCeiling-Challenge.lean"}
    scan = {}
    for f in sorted(list((ROOT / "packages").rglob("*.lean")) + list((ROOT / "repro").rglob("*.lean"))):
        rel = str(f.relative_to(ROOT)); src = strip(f.read_text(encoding="utf-8"))
        hits = {p: len(re.findall(p, src, flags=re.M)) for p in FORBID if re.findall(p, src, flags=re.M)}
        if rel in chal_files: hits.pop(r"(?<!\.)\bsorry\b", None)
        if hits: scan[rel] = hits
    note("source_scan", not scan, hits=scan)
    for p in PKGS:
        for ns, listed, chal, want in p["sets"]:
            n = len(re.findall(r"(?<!\.)\bsorry\b", strip((ROOT / chal).read_text())))
            note("stubs:" + chal, n == want, sorry=n, expected=want)
    lean, lake = tool("lean"), tool("lake")
    rc, out, _ = run([lean, "--version"], str(ROOT)); R["lean_version"] = out.strip()
    if "4.37.0" not in out: note("lean_version", False, version=out.strip()); raise SystemExit
    work = Path(tempfile.mkdtemp(prefix="verify_all_"))
    env = dict(os.environ); env.pop("LEAN_PATH", None)
    if PREFIX: env["PATH"] = str(Path(PREFIX) / "bin") + ":" + env.get("PATH", "")
    for p in PKGS:
        penv = dict(env)
        if p["name"] == "extras":
            d = work / "extras"; shutil.copytree(ROOT / p["source"], d / "Extras"); shutil.copy(ROOT / "packages/stabilizer-half-law/lean-toolchain", d)
        elif p.get("beside"):
            base = work / ("with_" + p["name"]); d = base / p["name"]
            shutil.copytree(ROOT / "packages" / p["beside"], base / p.get("beside_as", p["beside"])); shutil.copytree(ROOT / "packages" / p["name"], d)
        else:
            d = work / p["name"]; shutil.copytree(ROOT / "packages" / p["name"], d)
        for f in d.parent.rglob("*") if p.get("beside") else d.rglob("*"):
            if f.is_file(): f.chmod(0o644)
        t = time.monotonic()
        if p["name"] == "extras":
            penv["LEAN_PATH"] = str(d)
            q = subprocess.run([lean, "-o", "Extras/Ternary.olean", "Extras/Ternary.lean"], cwd=d, capture_output=True, text=True, env=penv, timeout=1500)
            leanrun = [lean]; checker = [tool("leanchecker")]
        else:
            q = subprocess.run([lake, "build", p.get("target", p["solution"])], cwd=d, capture_output=True, text=True, env=penv, timeout=1500)
            leanrun = [lake, "env", "lean"]; checker = [lake, "env", "leanchecker"]
        o = q.stdout + q.stderr; bad = [l for l in o.splitlines() if re.search(r"warning|error", l, re.I)]
        note("build:" + p["name"], q.returncode == 0 and not bad, rc=q.returncode, seconds=round(time.monotonic() - t, 2), flagged=bad[:10])
        names = [n for ns, listed, chal, want in p["sets"] for n in names_of(ns, listed, chal)]
        axn = names + p.get("extra_axioms", [])
        if "axioms" not in PHASES and "statements" not in PHASES: axn = []
        (d / "verify_probe.lean").write_text("".join("import %s\n" % i for i in p["imports"]) + "".join("#print axioms %s\n" % n for n in axn) + check_block(names))
        q = subprocess.run(leanrun + ["verify_probe.lean"], cwd=d, capture_output=True, text=True, env=penv, timeout=900)
        o = q.stdout + q.stderr; ax = {}
        for m in re.finditer(r"'([^']+)' depends on axioms: \[([^\]]*)\]", o): ax[m.group(1)] = [x.strip() for x in m.group(2).split(",") if x.strip()]
        for m in re.finditer(r"'([^']+)' does not depend on any axioms", o): ax[m.group(1)] = []
        nonstd = {k: v for k, v in ax.items() if set(v) - STD}; missing = [n for n in axn if n not in ax]
        if "axioms" in PHASES: note("axioms:" + p["name"], q.returncode == 0 and not nonstd and not missing, declarations=len(ax), nonstandard=nonstd, missing=missing)
        sol_types = probe_types(o)
        if p.get("ties"):
            (d / "verify_ties.lean").write_text("".join("import %s\n" % i for i in p["imports"]) + p["ties"])
            q = subprocess.run(leanrun + ["verify_ties.lean"], cwd=d, capture_output=True, text=True, env=penv, timeout=900)
            o = q.stdout + q.stderr
            note("ties:" + p["name"], q.returncode == 0 and not re.search(r"error|warning", o, re.I), rc=q.returncode, tail=o[-600:])
        for ns, listed, chal, want in (p["sets"] if "statements" in PHASES else []):
            nm = names_of(ns, listed, chal)
            if p.get("lake_chal"):
                c = d / "verify_chal.lean"; c.write_text((ROOT / chal).read_text(encoding="utf-8") + "\n" + check_block(nm), encoding="utf-8")
                q = subprocess.run(leanrun + ["verify_chal.lean"], cwd=d, capture_output=True, text=True, env=penv, timeout=600)
            else:
                c = work / ("chal_" + Path(chal).name.replace(".lean", "") + "_" + ns + ".lean")
                c.write_text((ROOT / chal).read_text(encoding="utf-8") + "\n" + check_block(nm), encoding="utf-8")
                q = subprocess.run([lean, str(c)], cwd=work, capture_output=True, text=True, env=env, timeout=600)
            ch_types = probe_types(q.stdout + q.stderr)
            differ = [n for n in nm if n not in sol_types or n not in ch_types or sol_types[n] != ch_types[n] or not sol_types[n]]
            note("statements:" + p["name"] + ":" + ns, q.returncode == 0 and len(nm) == want and not differ, compared=len(nm), differ=differ)
        if "leanchecker" in PHASES:
            t = time.monotonic(); q = subprocess.run(checker + ["--fresh", p["solution"]], cwd=d, capture_output=True, text=True, env=penv, timeout=1500)
            note("leanchecker_fresh:" + p["name"], q.returncode == 0, rc=q.returncode, seconds=round(time.monotonic() - t, 2))
    R["only"] = ONLY; R["phases"] = PHASES; R["lean_concurrency_cap"] = 1; R["declarations_total"] = sum(R["checks"][k]["compared"] for k in R["checks"] if k.startswith("statements:"))
    R["seconds"] = round(time.monotonic() - T0, 2); shutil.rmtree(work, ignore_errors=True)
except SystemExit:
    pass
except Exception as e:
    R["ok"] = False; R["exception"] = repr(e)
Path(OUT).write_text(json.dumps(R, indent=1, sort_keys=True))
print(json.dumps({"ok": R["ok"], "declarations_total": R.get("declarations_total"), "failed": [k for k, v in R["checks"].items() if not v["ok"]]}))
sys.exit(0 if R["ok"] else 1)
