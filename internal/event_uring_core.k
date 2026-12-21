namespace event_uring_core;

import std;

// 1=READ, 2=WRITE, 3=TIMEOUT
inline fn valid_uring_op(op: i64) -> bool {
    return op >= 1 && op <= 3;
}
