namespace verify_model_core;

import std;

inline fn bit_set(mask: i64, pos: i64) -> bool {
    return ((mask >> pos) & 1) != 0;
}
