# 06 - Quantum Error Correction

Small error-correcting and error-detecting code circuits for testing syndrome extraction and logical codeword survival.

## How to Run on Ojanvu Quantum Cloud

1. **In the Web Portal (`https://cloud.ojanvu.com`):**
   - Open **Compiler**, click **Import**, and upload any `.qasm` file from this folder (or paste the code directly into the editor).
   - Click **Run on Hardware**, choose your shot count (recommended: `1000` shots), and submit.

2. **Via the Python SDK (`pip install ojanvu`):**
```python
from pathlib import Path
from ojanvu import OjanvuClient

client = OjanvuClient(api_key="YOUR_API_KEY")
qasm = Path("repetition_code_3q.qasm").read_text()
res = client.run(qasm, shots=1000).result()
print(res.counts)
```

## Expected Results

| Circuit | Qubits | Expected Measurement Distribution |
| :--- | :---: | :--- |
| `repetition_code_3q.qasm` | 3 | ~50% `000`, ~50% `111` (valid codewords) |
| `repetition_code_5q.qasm` | 5 | `00111` at ~100% (data qubits `q[0..2] = 111`, ancilla syndromes `q[3..4] = 00`) |
| `four_qubit_detection_422.qasm` | 4 | ~50% `0000`, ~50% `1111` (even-parity logical codewords) |

## Circuit Descriptions

- **`repetition_code_3q.qasm`**: Encodes a single qubit in `|+>` across 3 physical qubits using the 3-qubit bit-flip repetition code.
- **`repetition_code_5q.qasm`**: Encodes logical `|1>` across 3 data qubits (`q[0..2]`) and extracts two parity checks onto ancillas `q[3]` and `q[4]`. Zero syndrome (`00`) confirms no bit-flip error occurred.
- **`four_qubit_detection_422.qasm`**: Prepares the logical `|00>` codeword of the `[[4,2,2]]` quantum error-detecting code, where any single-qubit bit-flip produces an odd-parity state that can be flagged and discarded.
