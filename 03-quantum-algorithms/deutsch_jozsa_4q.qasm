// 4-qubit Deutsch-Jozsa algorithm (3 input qubits + 1 ancilla, balanced oracle)
// Expected output on q[0..2]: non-zero bitstring (101 on q[2..0])
OPENQASM 2.0;
include "qelib1.inc";

qreg q[4];
creg c[4];

x q[3];
h q[0];
h q[1];
h q[2];
h q[3];

// Balanced oracle: f(x) = x0 XOR x2
cx q[0], q[3];
cx q[2], q[3];

h q[0];
h q[1];
h q[2];

measure q -> c;
