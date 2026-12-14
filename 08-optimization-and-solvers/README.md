# 08 - Optimization and Solvers

Ready-to-use matrix and graph payloads for Ojanvu Planck 2's dedicated optimization and linear-algebra endpoints:
- **Dense QUBO / Ising:** up to 512 all-to-all variables (`/v1/solve/qubo`, `/v1/solve/ising`)
- **Large-Scale Sparse Cloud BQM:** up to 1,000,000 variables (`/v1/solve/qubo/hybrid`)
- **Coherent Linear Solver (`Ax = b`):** up to 26x26 systems (`/v1/solve/linear`)

## How to Run on Ojanvu Quantum Cloud

1. **In the Web Portal (`https://cloud.ojanvu.com`):**
   - Open **Solvers & Optimization**, select **Combinatorial Optimization (QUBO / Ising)**, **BQM Solver (Up to 1M)**, or **Coherent Linear Solver (Ax = b)**, and paste or upload the matrix from any `.json` file here.

2. **Via the Python SDK (`pip install ojanvu`):**
```python
import json
from ojanvu import OjanvuClient

client = OjanvuClient(api_key="YOUR_API_KEY")

# Run Dense QUBO
cfg = json.load(open("maxcut_c4_qubo.json"))
res = client.solve_qubo(matrix=cfg["matrix"], shots=cfg["shots"]).result()
print("Best bitstring:", res.best_bitstring, "Energy:", res.energy)
```

## Expected Results

| File | Endpoint | Expected Optimal Result |
| :--- | :--- | :--- |
| `maxcut_c4_qubo.json` | `/v1/solve/qubo` | Energy `-4.0` on bitstring `[0, 1, 0, 1]` or `[1, 0, 1, 0]` |
| `linear_system_4x4.json` | `/v1/solve/linear` | Solution vector `x = [1.0, 2.0, -1.0, 3.0]` (`||Ax - b|| ~ 0`) |
| `sparse_bqm_2000_ring.json` | `/v1/solve/qubo/hybrid` | Alternating 2,000-bit Max-Cut assignment (`Cut ~ 2000`) |

## Example Descriptions

- **`maxcut_c4_qubo.json`**: Upper-triangular 4x4 QUBO matrix for Max-Cut on a 4-node ring graph, minimizing `E(x) = x^T Q x`.
- **`linear_system_4x4.json`**: 4x4 symmetric positive-definite linear system `Ax = b` with known exact integer solution `[1, 2, -1, 3]`.
- **`sparse_bqm_2000_ring.json`**: Configuration template for submitting a 2,000-variable sparse Max-Cut ring to the Cloud BQM solver (which scales up to 1,000,000 variables).
