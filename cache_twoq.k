namespace cache_twoq;

import std;
import .internal.cache_twoq_core;

struct TwoQ {
    cap_in:  i64    = 2,
    cap_out: i64    = 2,
    cap_am:  i64    = 2,
    in_len:  i64    = 0,
    out_len: i64    = 0,
    am_len:  i64    = 0,
    a1_in:   i64[8] = [0; 8],
    a1_out:  i64[8] = [0; 8],
    am:      i64[8] = [0; 8],
}

// target_queue: 1=A1in, 2=Am
struct PromoteResult {
    ok:           bool = false,
    rc:           i64  = 0,
    hit:          bool = false,
    promoted:     bool = false,
    target_queue: i64  = 0,
}

fn twoq_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid key or 2Q queue capacities";
}

fn promote_key(q: TwoQ&, key: i64) -> PromoteResult {
    if key <= 0 || q.cap_in <= 0 || q.cap_out <= 0 || q.cap_am <= 0 {
        return PromoteResult { ok: false, rc: 1, .. };
    }
    if cache_twoq_core::contains_key(q.am[..], q.am_len, key) {
        return PromoteResult { ok: true, rc: 0, hit: true, promoted: false, target_queue: 2 };
    }
    if cache_twoq_core::contains_key(q.a1_in[..], q.in_len, key) {
        return PromoteResult { ok: true, rc: 0, hit: true, promoted: false, target_queue: 1 };
    }
    let in_a1out = cache_twoq_core::contains_key(q.a1_out[..], q.out_len, key);
    if in_a1out {
        cache_twoq_core::push_fifo(q.am[..], q.am_len, q.cap_am, key);
        return PromoteResult { ok: true, rc: 0, hit: false, promoted: true, target_queue: 2 };
    }
    let ev = cache_twoq_core::push_fifo(q.a1_in[..], q.in_len, q.cap_in, key);
    if ev > 0 {
        cache_twoq_core::push_fifo(q.a1_out[..], q.out_len, q.cap_out, ev);
    }
    return PromoteResult { ok: true, rc: 0, hit: false, promoted: false, target_queue: 1 };
}
