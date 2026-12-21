namespace test_param;

import std;
import .internal.test_param_core;

struct ParamPlan {
    ok:          bool = false,
    rc:          i64  = 0,
    total_cases: i64  = 0,
}

inline fn param_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_parameter_axis"; }
    if rc == 2 { return "case_budget_exceeded"; }
    return "unknown_error";
}

inline fn expand_cases(axis_a: i64, axis_b: i64, max_cases: i64) -> ParamPlan {
    if axis_a <= 0 || axis_b <= 0 || max_cases <= 0 {
        return ParamPlan { ok: false, rc: 1, total_cases: 0 };
    }
    let total = test_param_core::checked_product(axis_a, axis_b);
    if total > max_cases {
        return ParamPlan { ok: false, rc: 2, total_cases: total };
    }
    return ParamPlan { ok: true, rc: 0, total_cases: total };
}
