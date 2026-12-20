import std;
import industry_scada from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let q0s:   const i64[2] = [0, 1];
    let q1s:   const i64[2] = [0, 1];
    let areas: const i64[4] = [0, 1, 2, 3];
    for a in 0..2 {
        for b in 0..2 {
            for ai in 0..4 {
                var cat = industry_scada::TagCatalog { .. };
                industry_scada::register_tag(cat, 1, 1, 10, q0s[a]);
                industry_scada::register_tag(cat, 2, 1, 20, q1s[b]);
                let wgood = if areas[ai] == 1 { (if q0s[a] == 0 { 1 } else { 0 }) + (if q1s[b] == 0 { 1 } else { 0 }) } else { 0 };
                let wsum = if areas[ai] == 1 { (if q0s[a] == 0 { 10 } else { 0 }) + (if q1s[b] == 0 { 20 } else { 0 }) } else { 0 };
                let exp = areas[ai] > 0 && wgood > 0;
                let r = industry_scada::list_tags(cat, areas[ai]);
                let post = if exp { r.rc == 0 && r.good_count == wgood && r.good_sum == wsum } else { r.rc > 0 && r.good_sum == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
