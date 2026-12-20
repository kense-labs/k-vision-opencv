import std;
import vision_opencv from "..";

fn main() {
    let img = [10, 200, 10, 200];
    let th = vision_opencv::process_frame(img[..], 2, 2, 0, 100);
    assert(th.ok && th.active_pixels == 2 && th.out[1] == 255 && th.out[0] == 0);
    let gx = vision_opencv::process_frame(img[..], 2, 2, 2, 0);
    assert(gx.ok && gx.out[1] == 190 && gx.out[0] == 0);

    let bad = vision_opencv::process_frame(img[..], 0, 2, 0, 100);
    assert(!bad.ok && bad.rc == 1);
    assert(vision_opencv::opencv_diagnostic(bad.rc) == "invalid operator (0=thresh, 1=invert, 2=grad_x) or frame dimensions");

    let inv = vision_opencv::process_frame(img[..], 2, 2, 1, 0);
    assert(inv.ok && inv.out[0] == 245 && inv.out[1] == 55);
    assert(vision_opencv::opencv_diagnostic(0) == "ok");
    print("E2E OK");
}
