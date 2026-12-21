namespace event_uring;

import std;
import .internal.event_uring_core;

struct Uring {
    sq_cap:    i64    = 4,
    sq_head:   i64    = 0,
    sq_tail:   i64    = 0,
    sq_len:    i64    = 0,
    ops:       i64[8] = [0; 8],
    user_data: i64[8] = [0; 8],
}

struct SubmitResult {
    ok:     bool = false,
    rc:     i64  = 0,
    slot:   i64  = -1,
    sq_len: i64  = 0,
}

inline fn uring_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid io_uring opcode or user_data"; }
    return "io_uring submission queue full";
}

inline fn submit_io(r: Uring&, op: i64, udata: i64) -> SubmitResult {
    if !event_uring_core::valid_uring_op(op) || udata <= 0 {
        return SubmitResult { ok: false, rc: 1, slot: -1, sq_len: r.sq_len };
    }
    if r.sq_len >= r.sq_cap {
        return SubmitResult { ok: false, rc: 2, slot: -1, sq_len: r.sq_len };
    }
    let idx = r.sq_tail;
    r.ops[(idx) & 7] = op;
    r.user_data[(idx) & 7] = udata;
    r.sq_tail = (r.sq_tail + 1) % r.sq_cap;
    r.sq_len += 1;
    return SubmitResult { ok: true, rc: 0, slot: idx, sq_len: r.sq_len };
}
