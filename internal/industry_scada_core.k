namespace industry_scada_core;

import std;

fn find_tag(ids: const i64[:], n: i64, tid: i64) -> i64 {
    for i in 0..n {
        if ids[i] == tid { return i; }
    }
    return -1;
}
