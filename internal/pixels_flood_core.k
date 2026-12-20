namespace pixels_flood_core;

import std;

fn bfs_count(grid: const i64[:], sx: i64, sy: i64, tol: i64) -> i64 {
    var vis: i64[16] = [0; 16];
    var qx:  i64[16] = [0; 16];
    var qy:  i64[16] = [0; 16];
    let target = grid[sy * 4 + sx];
    var head: i64 = 0;
    var tail: i64 = 0;
    qx[tail] = sx;
    qy[tail] = sy;
    tail += 1;
    vis[sy * 4 + sx] = 1;
    var filled: i64 = 0;
    let dxs: i64[4] = [1, -1, 0, 0];
    let dys: i64[4] = [0, 0, 1, -1];
    while head < tail {
        let cx = qx[head];
        let cy = qy[head];
        head += 1;
        filled += 1;
        for k in 0..4 {
            let nx = cx + dxs[k];
            let ny = cy + dys[k];
            if nx >= 0 && nx < 4 && ny >= 0 && ny < 4 {
                let ni = ny * 4 + nx;
                if vis[ni] == 0 && abs(grid[ni] - target) <= tol {
                    vis[ni] = 1;
                    qx[tail] = nx;
                    qy[tail] = ny;
                    tail += 1;
                }
            }
        }
    }
    return filled;
}
