namespace verify_conformance_core;

import std;

// state: 0=init, 1=open, 2=closed; msg: 1=HELLO, 2=DATA, 3=CLOSE
inline fn next_proto_state(st: i64, msg: i64) -> i64 {
    if st == 0 && msg == 1 { return 1; }
    if st == 1 && msg == 2 { return 1; }
    if st == 1 && msg == 3 { return 2; }
    return -1;
}
