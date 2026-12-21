namespace industry_asset;

import std;
import .internal.industry_asset_core;

struct AssetIdentity {
    ok:        bool = false,
    rc:        i64  = 0,
    asset_key: i64  = 0,
}

inline fn asset_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "isa95_hierarchy_id_out_of_range";
}

inline fn identify_asset(site: i64, area: i64, line: i64, unit: i64) -> AssetIdentity {
    if !industry_asset_core::in_1_99(site) || !industry_asset_core::in_1_99(area) || !industry_asset_core::in_1_99(line) || !industry_asset_core::in_1_99(unit) {
        return AssetIdentity { ok: false, rc: 1, .. };
    }
    let key = site * 1000000 + area * 10000 + line * 100 + unit;
    return AssetIdentity { ok: true, rc: 0, asset_key: key };
}
