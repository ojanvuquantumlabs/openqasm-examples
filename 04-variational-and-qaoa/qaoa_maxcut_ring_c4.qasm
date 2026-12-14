// 4-qubit p=1 QAOA for Max-Cut on a 4-node ring graph (C4)
// Optimal angles: gamma = pi/4 (0.7854), beta = pi/8 (0.3927)
// Expected Max-Cut = 3.0 / 4.0 (75%), peaking on |0101> and |1010>
OPENQASM 2.0;
include "qelib1.inc";

qreg q[4];
creg c[4];

h q[0];
h q[1];
h q[2];
h q[3];

// Cost layer (RZZ(-gamma) on edges 0-1, 1-2, 2-3, 3-0)
cx q[0], q[1];
rz(-0.7854) q[1];
cx q[0], q[1];

cx q[1], q[2];
rz(-0.7854) q[2];
cx q[1], q[2];

cx q[2], q[3];
rz(-0.7854) q[3];
cx q[2], q[3];

cx q[3], q[0];
rz(-0.7854) q[0];
cx q[3], q[0];

// Mixer layer (RX(2*beta))
rx(0.7854) q[0];
rx(0.7854) q[1];
rx(0.7854) q[2];
rx(0.7854) q[3];

measure q -> c;
