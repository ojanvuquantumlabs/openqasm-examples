// Single-qubit Bloch sphere rotations (rx, ry, rz)
OPENQASM 2.0;
include "qelib1.inc";

qreg q[1];
creg c[1];

ry(1.0471975512) q[0];
rz(0.7853981634) q[0];
rx(0.5235987756) q[0];

measure q -> c;
