// 2-qubit Bell singlet state |Psi-> = (|01> - |10>) / sqrt(2)
OPENQASM 2.0;
include "qelib1.inc";

qreg q[2];
creg c[2];

x q[0];
x q[1];
h q[0];
cx q[0], q[1];

measure q -> c;
