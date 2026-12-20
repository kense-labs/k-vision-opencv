import std;
import vision_opencv from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let img = [0, 255, 0, 255];
    for op in 0..4 {
        for w in 0..3 {
            let res = vision_opencv::process_frame(img[..], w, 2, op, 128);
            let expected = op <= 2 && w == 2;
            let post = if expected {
                res.rc == 0 && res.active_pixels == 2
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
