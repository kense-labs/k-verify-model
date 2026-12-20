namespace verify_model;

import std;
import .internal.verify_model_core;

struct ModelReport {
    ok:             bool = false,
    rc:             i64  = 0,
    states_visited: i64  = 0,
    invariant_ok:   bool = false,
}

fn model_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_model_parameters"; }
    if rc == 2 { return "state_space_budget_exceeded"; }
    if rc == 3 { return "safety_invariant_violated"; }
    return "unknown_error";
}

// Explore reachable states from 0 under x -> (x + step) % modulus; safety requires x <= safe_max
fn enumerate_states(modulus: i64, step: i64, max_states: i64, safe_max: i64) -> ModelReport {
    if modulus <= 0 || modulus > 16 || step <= 0 || max_states <= 0 || safe_max < 0 {
        return ModelReport { ok: false, rc: 1, .. };
    }
    var seen:    i64 = 1; // state 0 visited
    var visited: i64 = 1;
    var cur:     i64 = 0;
    if cur > safe_max {
        return ModelReport { ok: false, rc: 3, states_visited: 1, invariant_ok: false };
    }
    for _ in 0..modulus {
        let nxt = (cur + step) % modulus;
        if visited >= max_states && !verify_model_core::bit_set(seen, nxt) {
            return ModelReport { ok: false, rc: 2, states_visited: visited, invariant_ok: false };
        }
        if verify_model_core::bit_set(seen, nxt) { break; }
        seen = seen | (1 << nxt);
        visited += 1;
        cur = nxt;
        if cur > safe_max {
            return ModelReport { ok: false, rc: 3, states_visited: visited, invariant_ok: false };
        }
    }
    return ModelReport { ok: true, rc: 0, states_visited: visited, invariant_ok: true };
}
