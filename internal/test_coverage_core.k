namespace test_coverage_core;

import std;

inline fn pct_permille(covered: i64, total: i64) -> i64 {
    return (covered * 1000) / total;
}
