import std;
import cache_twoq from "..";

fn main() {
    var q = cache_twoq::TwoQ { cap_in: 1, cap_out: 2, cap_am: 2, .. };
    let r1 = cache_twoq::promote_key(q, 10);
    assert(r1.ok && !r1.hit && !r1.promoted && r1.target_queue == 1);
    let r2 = cache_twoq::promote_key(q, 20); // evicts 10 into a1_out
    assert(r2.ok && q.out_len == 1 && q.a1_out[0] == 10);
    let r3 = cache_twoq::promote_key(q, 10); // ghost hit -> promote to Am
    assert(r3.ok && r3.promoted && r3.target_queue == 2 && q.am_len == 1);

    let bad = cache_twoq::promote_key(q, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(cache_twoq::twoq_diagnostic(bad.rc) == "invalid key or 2Q queue capacities");
    // edge coverage
    let hit_am = cache_twoq::promote_key(q, 10);
    assert(hit_am.ok && hit_am.hit && hit_am.target_queue == 2);
    let hit_in = cache_twoq::promote_key(q, 20);
    assert(hit_in.ok && hit_in.hit && hit_in.target_queue == 1);
    print("E2E OK");
}
