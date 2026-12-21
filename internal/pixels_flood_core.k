namespace pixels_flood_core;

import std;

inline fn bfs_count(grid: const i64[:], sx: i64, sy: i64, tol: i64) -> i64 {
    let sidx = ((sy << 2) + sx) & 15;
    let target = if sidx < grid.len { grid[sidx] } else { 0 };
    var valid: i64 = 0;
    let lo = target - tol;
    let hi = target + tol;
    let lim = if grid.len < 16 { grid.len } else { 16 };
    for idx in 0..lim {
        let v = grid[idx];
        valid = valid | (if v >= lo && v <= hi { 1 << idx } else { 0 });
    }
    var reach: i64 = 1 << sidx;
    while true {
        let next = (reach | ((reach & 30583) << 1) | ((reach & 61166) >> 1) | (reach << 4) | (reach >> 4)) & valid;
        if next == reach { break; }
        reach = next;
    }
    var x = reach;
    x = x - ((x >> 1) & 21845);
    x = (x & 13107) + ((x >> 2) & 13107);
    x = (x + (x >> 4)) & 3855;
    return (x + (x >> 8)) & 31;
}
