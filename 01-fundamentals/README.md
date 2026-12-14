# 01 - Fundamentals

Core single-qubit and basic two-qubit building blocks for verifying state preparation, superposition, Bloch sphere rotations, Born probabilities, and phase kickback.

## How to Run on Ojanvu Quantum Cloud

1. **In the Web Portal (`https://cloud.ojanvu.com`):**
   - Open **Compiler**, click **Import**, and upload any `.qasm` file from this folder (or paste the code directly into the editor).
   - Click **Run on Hardware**, choose your shot count (recommended: `1000` shots), and submit.

2. **Via the Python SDK (`pip install ojanvu`):**
```python
from pathlib import Path
from ojanvu import OjanvuClient

client = OjanvuClient(api_key="YOUR_API_KEY")
qasm = Path("hadamard_superposition.qasm").read_text()
res = client.run(qasm, shots=1000).result()
print(res.counts)
```

## Expected Results

| Circuit | Qubits | Expected Measurement Distribution |
| :--- | :---: | :--- |
| `hadamard_superposition.qasm` | 1 | ~50% `0`, ~50% `1` |
| `uniform_superposition_4q.qasm` | 4 | All 16 bitstrings (`0000` to `1111`) at ~6.25% each |
| `pauli_rotations_1q.qasm` | 1 | `0` ~65.3%, `1` ~34.7% |
| `born_rule_sweep_4q.qasm` | 4 | Marginal `P(1)`: `q[0]=0.00`, `q[1]=0.25`, `q[2]=0.50`, `q[3]=0.75` |
| `phase_kickback.qasm` | 2 | `q[0]` deterministically `1` (`01` ~50%, `11` ~50%) |

## Circuit Descriptions

- **`hadamard_superposition.qasm`**: Applies a single Hadamard gate to `|0>` to create an unbiased 50/50 quantum coin flip, useful as a basic quantum random number generator check.
- **`uniform_superposition_4q.qasm`**: Places 4 qubits into an equal superposition of all 16 computational basis states.
- **`pauli_rotations_1q.qasm`**: Chains `ry`, `rz`, and `rx` rotations on a single qubit to verify continuous Bloch sphere gate accuracy.
- **`born_rule_sweep_4q.qasm`**: Prepares 4 independent qubits at `ry` angles `0`, `pi/3`, `pi/2`, and `2*pi/3` in one shot to verify `P(1) = sin^2(theta/2)`.
- **`phase_kickback.qasm`**: Prepares the target qubit in `|->` so a controlled-X gate kicks a `-1` phase back onto the control qubit, flipping `q[0]` from `|+>` to `|->` and then to `|1>` after the final Hadamard.
