# 05 - Quantum Chemistry and VQE

Variational Quantum Eigensolver (VQE) ansatz circuits for small molecules (`H2` and `LiH`), including computational (`ZZ`) and rotated (`XX`) Pauli measurement bases.

## How to Run on Ojanvu Quantum Cloud

1. **In the Web Portal (`https://cloud.ojanvu.com`):**
   - Open **Compiler**, click **Import**, and upload any `.qasm` file from this folder (or paste the code directly into the editor).
   - Click **Run on Hardware**, choose your shot count (recommended: `1000` shots), and submit.

2. **Via the Python SDK (`pip install ojanvu`):**
```python
from pathlib import Path
from ojanvu import OjanvuClient

client = OjanvuClient(api_key="YOUR_API_KEY")
qasm = Path("h2_vqe_zz_basis.qasm").read_text()
res = client.run(qasm, shots=1000).result()
print(res.counts)
```

## Expected Results

| Circuit | Qubits | Expected Measurement Distribution / Observable |
| :--- | :---: | :--- |
| `h2_vqe_zz_basis.qasm` | 2 | `01` ~98.8%, `10` ~1.2% (`<Z0> = -0.975`, `<Z1> = +0.975`, `<Z0 Z1> = -1.000`) |
| `h2_vqe_xx_basis.qasm` | 2 | `<X0 X1> = -0.2216` (combine with `ZZ` basis to get `H2` electronic energy `-1.8573 Ha`) |
| `h2_double_cx_ansatz.qasm` | 2 | Non-trivial 2-qubit distribution testing double-`cx` UCCSD-style entanglement |
| `lih_active_space_2q.qasm` | 2 | `01` ~97.6%, `10` ~2.4% active-space trial occupation |

## Circuit Descriptions

- **`h2_vqe_zz_basis.qasm`**: Prepares the equilibrium (`R = 0.7414 A`, STO-3G parity-mapped) 2-qubit `H2` ground-state ansatz and measures in the computational `ZZ` basis.
- **`h2_vqe_xx_basis.qasm`**: Prepares the exact same `H2` ground-state ansatz and appends Hadamard gates to measure the `<X0 X1>` off-diagonal correlation term.
- **`h2_double_cx_ansatz.qasm`**: Two-`cx` variational ansatz modeling a parameterized `exp(-i * theta * Z0 Z1)` entangling block with local single-qubit rotations.
- **`lih_active_space_2q.qasm`**: Compact 2-qubit active-space trial state for lithium hydride (`LiH`) ground-state energy estimation.
