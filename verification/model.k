import std;
import event_uring from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for pre in 0..4 {
        for op in 0..5 {
            var u = event_uring::Uring { sq_cap: 3, .. };
            for k in 0..pre { let _ = event_uring::submit_io(u, 1, k + 1); }
            let exp = op >= 1 && op <= 3 && pre < 3;
            let r = event_uring::submit_io(u, op, 99);
            let post = if exp { r.rc == 0 && r.sq_len == pre + 1 && u.sq_len == pre + 1 } else { r.rc > 0 && u.sq_len == pre };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
