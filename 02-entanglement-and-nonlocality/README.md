# 02 - Entanglement and Nonlocality

Bell states, multi-qubit GHZ states, and a CHSH Bell inequality measurement basis circuit.

## How to Run on Ojanvu Quantum Cloud

1. **In the Web Portal (`https://cloud.ojanvu.com`):**
   - Open **Compiler**, click **Import**, and upload any `.qasm` file from this folder (or paste the code directly into the editor).
   - Click **Run on Hardware**, choose your shot count (recommended: `1000` shots), and submit.

2. **Via the Python SDK (`pip install ojanvu`):**
```python
from pathlib import Path
from ojanvu import OjanvuClient

client = OjanvuClient(api_key="YOUR_API_KEY")
qasm = Path("bell_phi_plus.qasm").read_text()
res = client.run(qasm, shots=1000).result()
print(res.counts)
```

## Expected Results

| Circuit | Qubits | Expected Measurement Distribution |
| :--- | :---: | :--- |
| `bell_phi_plus.qasm` | 2 | ~50% `00`, ~50% `11` |
| `bell_psi_minus.qasm` | 2 | ~50% `01`, ~50% `10` |
| `ghz_3q.qasm` | 3 | ~50% `000`, ~50% `111` |
| `ghz_8q.qasm` | 8 | ~50% `00000000`, ~50% `11111111` |
| `chsh_bell_setting.qasm` | 2 | `00` ~42.7%, `11` ~42.7%, `01` ~7.3%, `10` ~7.3% (`E = +0.7071`) |

## Circuit Descriptions

- **`bell_phi_plus.qasm`**: Standard 2-qubit Bell state `(|00> + |11>) / sqrt(2)` with correlated measurement outcomes.
- **`bell_psi_minus.qasm`**: 2-qubit Bell singlet state `(|01> - |10>) / sqrt(2)` with anti-correlated measurement outcomes.
- **`ghz_3q.qasm`**: 3-qubit Greenberger-Horne-Zeilinger state showing all-zero / all-one parity correlation.
- **`ghz_8q.qasm`**: 8-qubit GHZ state constructed with a log-depth binary tree of `cx` gates (depth 4 instead of depth 8).
- **`chsh_bell_setting.qasm`**: Prepares `|Phi+>` followed by local `ry(-pi/2)` on `q[0]` and `ry(-pi/4)` on `q[1]`, corresponding to the `(a', b)` setting of a CHSH Bell test.
