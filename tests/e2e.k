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
    print("E2E OK");
}
