# 03 - Quantum Algorithms

Textbook quantum algorithms written in clean, standard OpenQASM 2.0.

## How to Run on Ojanvu Quantum Cloud

1. **In the Web Portal (`https://cloud.ojanvu.com`):**
   - Open **Compiler**, click **Import**, and upload any `.qasm` file from this folder (or paste the code directly into the editor).
   - Click **Run on Hardware**, choose your shot count (recommended: `1000` shots), and submit.

2. **Via the Python SDK (`pip install ojanvu`):**
```python
from pathlib import Path
from ojanvu import OjanvuClient

client = OjanvuClient(api_key="YOUR_API_KEY")
qasm = Path("grover_2q_target11.qasm").read_text()
res = client.run(qasm, shots=1000).result()
print(res.counts)
```

## Expected Results

| Circuit | Qubits | Expected Measurement Distribution |
| :--- | :---: | :--- |
| `deutsch_balanced.qasm` | 2 | `q[0] = 1` (`01` ~50%, `11` ~50%) confirming a balanced oracle |
| `deutsch_jozsa_4q.qasm` | 4 | Data register `q[2..0]` reads `101` (`0101` ~50%, `1101` ~50%) |
| `bernstein_vazirani_6q.qasm` | 6 | Data register `q[4..0]` recovers hidden string `10110` |
| `grover_2q_target11.qasm` | 2 | `11` at ~100% probability in 1 Grover iteration |
| `qft_3q.qasm` | 3 | Uniform amplitude distribution over all 8 states (`~12.5%` each) |
| `quantum_teleportation_3q.qasm` | 3 | `q[2]` reproduces the `ry(0.8)` state conditioned on `q[0..1]` |

## Circuit Descriptions

- **`deutsch_balanced.qasm`**: Solves Deutsch's problem in a single oracle query; measuring `q[0] = 1` proves the oracle is balanced.
- **`deutsch_jozsa_4q.qasm`**: 4-qubit Deutsch-Jozsa circuit (3 input qubits and 1 ancilla) with balanced oracle `f(x) = x0 XOR x2`.
- **`bernstein_vazirani_6q.qasm`**: Recovers the 5-bit hidden string `10110` in a single oracle evaluation.
- **`grover_2q_target11.qasm`**: Runs 1 oracle + diffusion iteration on 2 qubits to amplify the marked target `|11>` to unit probability.
- **`qft_3q.qasm`**: 3-qubit Quantum Fourier Transform applied to basis state `|101>` using `h` and controlled-phase `cu1` gates.
- **`quantum_teleportation_3q.qasm`**: Deferred-measurement 3-qubit teleportation circuit transferring a non-Clifford `ry(0.8)` state from `q[0]` to `q[2]`.
