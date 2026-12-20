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
    assert(pixels_flood::flood_diagnostic(0) == "ok");
    assert(pixels_flood::flood_diagnostic(1) == "invalid_grid_size");
    assert(pixels_flood::flood_diagnostic(2) == "seed_out_of_bounds");
    assert(pixels_flood::flood_diagnostic(3) == "negative_tolerance");
    assert(pixels_flood::flood_diagnostic(99) == "unknown_error");
    let cov_r_1 = pixels_flood::fill_region(g[..], 0, 0, -1);
    assert(!cov_r_1.ok && cov_r_1.rc == 3);
    let cov_s: i64[2] = [1, 2];
    let cov_e1 = pixels_flood::fill_region(cov_s[..], 0, 0, 5);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    print("E2E OK");
}
