import std;
import verify_conformance from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for m0 in 1..4 {
        for m1 in 1..4 {
            for m2 in 1..4 {
                let seq: i64[3] = [m0, m1, m2];
                // Only valid 3-message sequence ending in closed is [1, 2, 3]
                let exp = m0 == 1 && m1 == 2 && m2 == 3;
                let r = verify_conformance::validate_messages(seq[..]);
                let post = if exp {
                    r.rc == 0 && r.final_state == 2 && r.bad_index == -1
                } else {
                    r.rc > 0 && r.bad_index >= 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
