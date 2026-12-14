// 5-qubit bit-flip repetition code (3 data qubits + 2 parity ancillas)
OPENQASM 2.0;
include "qelib1.inc";

qreg q[5];
creg c[5];

// Encode logical |1> on q[0..2]
x q[0];
cx q[0], q[1];
cx q[0], q[2];

// Syndrome extraction onto ancillas q[3], q[4]
cx q[0], q[3];
cx q[1], q[3];
cx q[1], q[4];
cx q[2], q[4];

measure q -> c;
