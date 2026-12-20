import std;
import pixels_flood from "..";

fn main() {
    let g: i64[16] = [
        10, 10, 90, 90,
        10, 10, 90, 90,
        90, 90, 90, 90,
        90, 90, 90, 90,
    ];
    let r = pixels_flood::fill_region(g[..], 0, 0, 5);
    assert(r.ok && r.rc == 0 && r.filled_count == 4 && r.seed_value == 10);

    let e = pixels_flood::fill_region(g[..], 4, 0, 5);
    assert(!e.ok && e.rc == 2);
    assert(pixels_flood::flood_diagnostic(e.rc) == "seed_out_of_bounds");

    let r2 = pixels_flood::fill_region(g[..], 0, 0, 100);
    assert(r2.ok && r2.filled_count == 16);
    print("E2E OK");
}
