import std;
import industry_asset from "..";

fn main() {
    let a = industry_asset::identify_asset(1, 2, 3, 4);
    assert(a.ok && a.asset_key == 1020304);

    let bad = industry_asset::identify_asset(1, 0, 3, 4);
    assert(!bad.ok && bad.rc == 1);
    assert(industry_asset::asset_diagnostic(bad.rc) == "isa95_hierarchy_id_out_of_range");
    print("E2E OK");
}
