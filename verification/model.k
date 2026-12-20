import std;
import verify_model from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    // mod 6: step=2 -> {0,2,4} (cnt=3, max=4); step=3 -> {0,3} (cnt=2, max=3); step=1 -> {0..5} (cnt=6, max=5)
    let steps:   i64[3] = [1, 2, 3];
    let budgets: i64[3] = [2, 3, 6];
    let safes:   i64[3] = [3, 4, 5];
    for si in 0..3 {
        for bi in 0..3 {
            for fi in 0..3 {
                let st = steps[si];
                let bud = budgets[bi];
                let sf = safes[fi];
                let need_cnt = if st == 1 { 6 } else if st == 2 { 3 } else { 2 };
                let max_val = if st == 1 { 5 } else if st == 2 { 4 } else { 3 };
                let exp = bud >= need_cnt && sf >= max_val;
                let r = verify_model::enumerate_states(6, st, bud, sf);
                let post = if exp {
                    r.rc == 0 && r.states_visited == need_cnt && r.invariant_ok
                } else {
                    r.rc > 0 && !r.invariant_ok
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
