import std;
import cache_twoq from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for where in 0..4 {
        // where: 0=none, 1=in A1in, 2=in A1out, 3=in Am
        for key in 0..3 {
            for cap in 1..3 {
                var q = cache_twoq::TwoQ { cap_in: cap, cap_out: 2, cap_am: 2, .. };
                if where == 1 { q.a1_in[0] = 1; q.in_len = 1; }
                else if where == 2 { q.a1_out[0] = 1; q.out_len = 1; }
                else if where == 3 { q.am[0] = 1; q.am_len = 1; }
                let exp = key > 0;
                let is_k1 = key == 1;
                let whit = exp && is_k1 && (where == 1 || where == 3);
                let wprom = exp && is_k1 && where == 2;
                let wtq = if is_k1 && (where == 2 || where == 3) { 2 } else { 1 };
                let r = cache_twoq::promote_key(q, key);
                let post = if exp {
                    r.rc == 0 && r.hit == whit && r.promoted == wprom && r.target_queue == wtq && q.in_len <= cap && q.am_len <= 2
                } else {
                    r.rc > 0 && !r.hit && !r.promoted
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
