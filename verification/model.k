import std;
import pixels_flood from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let g: i64[16] = [
        10, 10, 90, 90,
        10, 10, 90, 90,
        90, 90, 90, 90,
        90, 90, 90, 90,
    ];
    let sxs:  i64[4] = [-1, 0, 3, 4];
    let tols: i64[3] = [-1, 0, 100];
    for si in 0..4 {
        for ti in 0..3 {
            let sx = sxs[si];
            let tol = tols[ti];
            let res = pixels_flood::fill_region(g[..], sx, 0, tol);
            let exp = (sx >= 0 && sx < 4) && (tol >= 0);
            let exp_cnt = if tol == 100 { 16 } else if sx == 0 { 4 } else { 12 };
            let post = if exp {
                res.rc == 0 && res.filled_count == exp_cnt
            } else {
                res.rc > 0 && res.filled_count == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
