// 3-qubit Quantum Fourier Transform on input state |101>
OPENQASM 2.0;
include "qelib1.inc";

qreg q[3];
creg c[3];

// Prepare |101>
x q[0];
x q[2];

// QFT
h q[2];
cu1(1.5707963268) q[1], q[2];
cu1(0.7853981634) q[0], q[2];
h q[1];
cu1(1.5707963268) q[0], q[1];
h q[0];

measure q -> c;
