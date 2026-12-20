import std;
import test_param from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for a in 0..4 {
        for b in 0..4 {
            for lim_i in 0..2 {
                let lim = if lim_i == 0 { 4 } else { 9 };
                let exp = a > 0 && b > 0 && (a * b) <= lim;
                let r = test_param::expand_cases(a, b, lim);
                let post = if exp { r.rc == 0 && r.total_cases == a * b } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
