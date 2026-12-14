// 2-qubit phase kickback demonstration
// Target qubit in |-> kicks a Z phase onto control qubit q[0], flipping it to |1>
OPENQASM 2.0;
include "qelib1.inc";

qreg q[2];
creg c[2];

x q[1];
h q[0];
h q[1];
cx q[0], q[1];
h q[0];

measure q -> c;
