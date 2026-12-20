import std;
import test_coverage from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for a0 in -1..2 {
        for a1 in 0..2 {
            for b0 in 0..2 {
                for b1 in 0..2 {
                    let a: i64[2] = [a0, a1];
                    let b: i64[2] = [b0, b1];
                    let exp = a0 >= 0;
                    let c0 = if a0 + b0 > 0 { 1 } else { 0 };
                    let c1 = if a1 + b1 > 0 { 1 } else { 0 };
                    let r = test_coverage::merge_hits(a[..], b[..]);
                    let post = if exp {
                        r.rc == 0 && r.covered_lines == c0 + c1 && r.total_hits == a0 + a1 + b0 + b1 && r.permille == ((c0 + c1) * 1000) / 2
                    } else {
                        r.rc == 2
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
