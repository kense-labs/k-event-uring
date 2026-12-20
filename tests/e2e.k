import std;
import event_uring from "..";

fn main() {
    var u = event_uring::Uring { sq_cap: 2, .. };
    let s1 = event_uring::submit_io(u, 1, 100);
    let s2 = event_uring::submit_io(u, 2, 200);
    assert(s1.ok && s1.slot == 0 && s2.ok && s2.slot == 1 && u.sq_len == 2);

    let full = event_uring::submit_io(u, 1, 300);
    assert(!full.ok && full.rc == 2);
    assert(event_uring::uring_diagnostic(full.rc) == "io_uring submission queue full");
    let e1 = event_uring::submit_io(u, 0, 100);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
