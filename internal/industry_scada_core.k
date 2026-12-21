namespace industry_scada_core;

import std;

inline fn find_tag(ids: const i64[:], n: i64, tid: i64) -> i64 {
    let lim = if n < ids.len { n } else { ids.len };
    for i in 0..lim {
        if ids[i] == tid { return i; }
    }
    return -1;
}
