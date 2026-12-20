import std;
import verify_model from "..";

fn main() {
    // mod 6, step 2 => states {0, 2, 4} (3 states, max=4)
    let r = verify_model::enumerate_states(6, 2, 4, 4);
    assert(r.ok && r.states_visited == 3 && r.invariant_ok);

    let trunc = verify_model::enumerate_states(6, 2, 2, 5); // only budget 2 for 3 reachable states => fail-closed
    assert(!trunc.ok && trunc.rc == 2);
    assert(verify_model::model_diagnostic(trunc.rc) == "state_space_budget_exceeded");

    let bad_inv = verify_model::enumerate_states(6, 2, 6, 3); // reaches 4 > 3
    assert(!bad_inv.ok && bad_inv.rc == 3);
    assert(verify_model::model_diagnostic(3) == "safety_invariant_violated");
    assert(verify_model::model_diagnostic(99) == "unknown_error");
    let e1 = verify_model::enumerate_states(0, 1, 4, 4);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
