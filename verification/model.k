import std;
import industry_asset from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sites: const i64[2] = [0, 2];
    let lines: const i64[4] = [0, 1, 50, 100];
    let units: const i64[2] = [5, 99];
    for si in 0..2 {
        for li in 0..4 {
            for ui in 0..2 {
                let exp = sites[si] >= 1 && lines[li] >= 1 && lines[li] <= 99;
                let r = industry_asset::identify_asset(sites[si], 10, lines[li], units[ui]);
                let wk = sites[si] * 1000000 + 100000 + lines[li] * 100 + units[ui];
                let post = if exp { r.rc == 0 && r.asset_key == wk } else { r.rc == 1 && r.asset_key == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
