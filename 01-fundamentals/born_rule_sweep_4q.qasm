// 4 parallel qubits prepared at ry angles 0, pi/3, pi/2, and 2*pi/3
// Expected P(1): q[0]=0.00, q[1]=0.25, q[2]=0.50, q[3]=0.75
OPENQASM 2.0;
include "qelib1.inc";

qreg q[4];
creg c[4];

id q[0];
ry(1.0471975512) q[1];
ry(1.5707963268) q[2];
ry(2.0943951024) q[3];

measure q -> c;
