namespace industry_scada;

import std;
import .internal.industry_scada_core;

struct TagCatalog {
    count:   i64     = 0,
    tag_id:  i64[16] = [0; 16],
    area:    i64[16] = [0; 16],
    value:   i64[16] = [0; 16],
    quality: i64[16] = [0; 16], // 0=good, 1=bad/missing
}

struct TagListResult {
    ok:         bool = false,
    rc:         i64  = 0,
    good_count: i64  = 0,
    bad_count:  i64  = 0,
    good_sum:   i64  = 0,
}

inline fn scada_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_area_id"; }
    return "no_good_tags_in_area";
}

inline fn register_tag(cat: TagCatalog&, tid: i64, area_id: i64, val: i64, qual: i64) -> bool {
    if tid <= 0 || area_id <= 0 || cat.count >= 16 { return false; }
    if industry_scada_core::find_tag(cat.tag_id[..], cat.count, tid) >= 0 { return false; }
    let i = cat.count;
    let ii = i & 15;
    cat.tag_id[ii] = tid; cat.area[ii] = area_id; cat.value[ii] = val; cat.quality[ii] = qual;
    cat.count = i + 1;
    return true;
}

inline fn list_tags(cat: TagCatalog&, area_id: i64) -> TagListResult {
    if area_id <= 0 {
        return TagListResult { ok: false, rc: 1, .. };
    }
    var good: i64 = 0;
    var bad:  i64 = 0;
    var sum:  i64 = 0;
    for i in 0..16 {
        if i >= cat.count { break; }
        if cat.area[i] == area_id && cat.quality[i] == 0 {
            good += 1;
            sum += cat.value[i];
        } else if cat.area[i] == area_id {
            bad += 1;
        }
    }
    if good == 0 {
        return TagListResult { ok: false, rc: 2, good_count: 0, bad_count: bad, good_sum: 0 };
    }
    return TagListResult { ok: true, rc: 0, good_count: good, bad_count: bad, good_sum: sum };
}
