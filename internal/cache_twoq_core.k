namespace cache_twoq_core;

import std;

inline fn _k_at_i64(b: const i64[:], i: i64) -> i64 {
    return if i >= 0 && i < b.len { b[i] } else { 0 };
}
inline fn contains_key(arr: const i64[:], len: i64, k: i64) -> bool {
    for i in 0..len {
        if _k_at_i64(arr[..], i) == k { return true; }
    }
    return false;
}

inline fn push_fifo(arr: i64[:], len: i64&, cap: i64, k: i64) -> i64 {
    if len < cap {
        arr[len] = k;
        len += 1;
        return -1;
    }
    let ev = arr[0];
    for i in 1..cap { arr[i - 1] = _k_at_i64(arr[..], i); }
    arr[cap - 1] = k;
    return ev;
}
