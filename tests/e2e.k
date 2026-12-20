import std;
import industry_scada from "..";

fn main() {
    var cat = industry_scada::TagCatalog { .. };
    assert(industry_scada::register_tag(cat, 1, 10, 50, 0));
    assert(industry_scada::register_tag(cat, 2, 10, 999, 1)); // bad quality ignored
    let r = industry_scada::list_tags(cat, 10);
    assert(r.ok && r.good_count == 1 && r.bad_count == 1 && r.good_sum == 50);

    let bad = industry_scada::list_tags(cat, 99);
    assert(!bad.ok && bad.rc == 2);
    assert(industry_scada::scada_diagnostic(bad.rc) == "no_good_tags_in_area");

    let b1 = industry_scada::list_tags(cat, 0);
    assert(!b1.ok && b1.rc == 1);
    assert(industry_scada::scada_diagnostic(0) == "ok");
    assert(industry_scada::scada_diagnostic(1) == "invalid_area_id");
    print("E2E OK");
}
