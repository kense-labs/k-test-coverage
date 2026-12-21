namespace test_coverage;

import std;
import .internal.test_coverage_core;

struct CoverageReport {
    ok:            bool = false,
    rc:            i64  = 0,
    covered_lines: i64  = 0,
    total_hits:    i64  = 0,
    permille:      i64  = 0,
}

inline fn coverage_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "mismatched_or_empty_line_table"; }
    if rc == 2 { return "negative_hit_count"; }
    return "unknown_error";
}

inline fn merge_hits(a: const i64[:], b: const i64[:]) -> CoverageReport {
    if a.len == 0 || a.len != b.len {
        return CoverageReport { ok: false, rc: 1, .. };
    }
    var covered: i64 = 0;
    var hits:    i64 = 0;
    for i in 0..a.len {
        if a[i] < 0 || b[i] < 0 {
            return CoverageReport { ok: false, rc: 2, .. };
        }
        let merged = a[i] + b[i];
        hits += merged;
        if merged > 0 { covered += 1; }
    }
    return CoverageReport {
        ok:            true,
        rc:            0,
        covered_lines: covered,
        total_hits:    hits,
        permille:      test_coverage_core::pct_permille(covered, a.len),
    };
}
