import std;
import verify_conformance from "..";

fn main() {
    let good: i64[3] = [1, 2, 3];
    let r = verify_conformance::validate_messages(good[..]);
    assert(r.ok && r.final_state == 2 && r.bad_index == -1);

    let bad: i64[3] = [2, 1, 3];
    let e = verify_conformance::validate_messages(bad[..]);
    assert(!e.ok && e.rc == 2 && e.bad_index == 0);
    assert(verify_conformance::conformance_diagnostic(e.rc) == "protocol_transition_violation");
    assert(verify_conformance::conformance_diagnostic(3) == "session_not_cleanly_closed");
    assert(verify_conformance::conformance_diagnostic(99) == "unknown_error");
    var emp: i64[>..] = [];
    let e1 = verify_conformance::validate_messages(emp[..]);
    assert(!e1.ok && e1.rc == 1);
    let unclosed: i64[2] = [1, 2];
    let e3 = verify_conformance::validate_messages(unclosed[..]);
    assert(!e3.ok && e3.rc == 3);
    print("E2E OK");
}
