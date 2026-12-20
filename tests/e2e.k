import std;
import test_coverage from "..";

fn main() {
    let a: i64[4] = [1, 0, 2, 0];
    let b: i64[4] = [0, 1, 0, 0];
    let r = test_coverage::merge_hits(a[..], b[..]);
    assert(r.ok && r.covered_lines == 3 && r.total_hits == 4 && r.permille == 750);

    let c: i64[2] = [1, 2];
    let bad = test_coverage::merge_hits(a[..], c[..]);
    assert(!bad.ok && bad.rc == 1);
    assert(test_coverage::coverage_diagnostic(bad.rc) == "mismatched_or_empty_line_table");
    print("E2E OK");
}
