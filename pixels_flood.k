namespace pixels_flood;

import std;
import .internal.pixels_flood_core;

struct FloodResult {
    ok:           bool = false,
    rc:           i64  = 0,
    filled_count: i64  = 0,
    seed_value:   i64  = 0,
}

inline fn flood_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_grid_size"; }
    if rc == 2 { return "seed_out_of_bounds"; }
    if rc == 3 { return "negative_tolerance"; }
    return "unknown_error";
}

inline fn fill_region(grid: const i64[:], seed_x: i64, seed_y: i64, tol: i64) -> FloodResult {
    if grid.len != 16 {
        return FloodResult { ok: false, rc: 1, .. };
    }
    if seed_x < 0 || seed_x >= 4 || seed_y < 0 || seed_y >= 4 {
        return FloodResult { ok: false, rc: 2, .. };
    }
    if tol < 0 || tol > 255 {
        return FloodResult { ok: false, rc: 3, .. };
    }
    let cnt = pixels_flood_core::bfs_count(grid, seed_x, seed_y, tol);
    return FloodResult {
        ok:           true,
        rc:           0,
        filled_count: cnt,
        seed_value:   grid[seed_y * 4 + seed_x],
    };
}
