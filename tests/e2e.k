import std;
import test_param from "..";

fn main() {
    let r = test_param::expand_cases(3, 4, 16);
    assert(r.ok && r.total_cases == 12);

    let big = test_param::expand_cases(5, 5, 16);
    assert(!big.ok && big.rc == 2 && big.total_cases == 25);
    assert(test_param::param_diagnostic(big.rc) == "case_budget_exceeded");

    let empty = test_param::expand_cases(0, 4, 16);
    assert(!empty.ok && empty.rc == 1);
    assert(test_param::param_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
