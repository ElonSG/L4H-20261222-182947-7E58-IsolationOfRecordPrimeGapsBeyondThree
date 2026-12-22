"""Generate compact prime proofs in small independent Lean modules."""
from pathlib import Path
import re

root = Path(__file__).resolve().parent
source = (root / "Finite155921.lean").read_text()
pattern = re.compile(
    r"set_option maxRecDepth 8192 in\nset_option maxHeartbeats 0 in\n"
    r"private theorem (block\d+_mesh\d+) : Mesh (\d+) (\d+) (\d+) :=\n"
    r"  meshCheck_sound \(xs := \[([^\]]*)\]\) \(by decide \+kernel\)\n\n"
)
chunks = list(pattern.finditer(source))
assert chunks
batches = []
for start in range(0,len(chunks),4):
    module = f"MeshBatch{len(batches):02}"
    batches.append(module)
    code = ["import Mesh", "import Mathlib.Tactic.NormNum.Prime", "", "namespace RecordGapResearch", ""]
    for match in chunks[start:start+4]:
        name,width,a,c,tail = match.groups()
        landmarks = [int(a), *map(int,tail.split(", "))]
        assert landmarks[-1] == int(c)
        code += [
            "set_option maxRecDepth 8192 in",
            "set_option maxHeartbeats 0 in",
            f"theorem {name} : Mesh {width} {a} {c} := by"
        ]
        for i,p in enumerate(landmarks):
            code += [f"  have h{i} : Nat.Prime {p} := by norm_num"]
        term = f"Mesh.point {landmarks[-1]} h{len(landmarks)-1}"
        for i in reversed(range(len(landmarks)-1)):
            term = f"Mesh.step h{i} h{i+1} (by decide) (by decide) ({term})"
        code += ["  exact " + term, ""]
    code += ["end RecordGapResearch", ""]
    (root / (module + ".lean")).write_text("\n".join(code))

body = pattern.sub("",source)
imports = "\n".join("import " + b for b in batches)
body = body.replace("import Mesh",imports+"\nimport Mathlib.Tactic.IntervalCases\nimport Mathlib.Tactic.NormNum.Prime",1)
pair_pattern = re.compile(
    r"(private theorem block\d+_pair : primePair (\d+) (\d+) := by)\n"
    r"  unfold primePair\n  decide \+kernel"
)
def certify_pair(match):
    header,a,b = match.groups()
    close = "  interval_cases x\n  norm_num" if int(b)-int(a) == 2 else "  interval_cases x <;> norm_num"
    return (
        f"{header}\n"
        "  refine ⟨by norm_num, by norm_num, by decide, ?_⟩\n"
        "  intro x hx\n"
        f"  have hlo : {a} < x := (Finset.mem_Ioo.mp hx).1\n"
        f"  have hhi : x < {b} := (Finset.mem_Ioo.mp hx).2\n"
        + close
    )
body, pair_count = pair_pattern.subn(certify_pair,body)
assert pair_count == 13
(root / "Finite155921Batched.lean").write_text(body)
(root / "mesh-batches.txt").write_text("\n".join(batches+["Finite155921Batched"])+"\n")
print(f"Generated {len(chunks)} mesh chunks in {len(batches)} separately checked modules.")
