namespace verify_conformance;

import std;
import .internal.verify_conformance_core;

struct ConformanceOut {
    ok:          bool = false,
    rc:          i64  = 0,
    final_state: i64  = 0,
    bad_index:   i64  = -1,
}

inline fn conformance_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_message_sequence"; }
    if rc == 2 { return "protocol_transition_violation"; }
    if rc == 3 { return "session_not_cleanly_closed"; }
    return "unknown_error";
}

inline fn validate_messages(msgs: const i64[:]) -> ConformanceOut {
    if msgs.len == 0 {
        return ConformanceOut { ok: false, rc: 1, .. };
    }
    var st: i64 = 0;
    for i in 0..msgs.len {
        let nxt = verify_conformance_core::next_proto_state(st, msgs[i]);
        if nxt < 0 {
            return ConformanceOut { ok: false, rc: 2, final_state: st, bad_index: i };
        }
        st = nxt;
    }
    if st != 2 {
        return ConformanceOut { ok: false, rc: 3, final_state: st, bad_index: msgs.len - 1 };
    }
    return ConformanceOut { ok: true, rc: 0, final_state: 2, bad_index: -1 };
}
