namespace vision_opencv;

import std;
import .internal.vision_opencv_core;

struct FrameOut {
    ok:            bool    = false,
    rc:            i64     = 0,
    width:         i64     = 0,
    height:        i64     = 0,
    active_pixels: i64     = 0,
    out:           i64[64] = [0; 64],
}

inline fn opencv_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid operator (0=thresh, 1=invert, 2=grad_x) or frame dimensions";
}

// op: 0=threshold(>=thresh -> 255), 1=invert(255-p), 2=horizontal abs gradient
inline fn process_frame(pixels: const i64[:], w: i64, h: i64, op: i64, thresh: i64) -> FrameOut {
    if op < 0 || op > 2 || w < 1 || h < 1 || w * h > 64 || pixels.len != w * h {
        return FrameOut { ok: false, rc: 1, .. };
    }
    var res = FrameOut { ok: true, rc: 0, width: w, height: h, .. };
    for r in 0..h {
        for c in 0..w {
            let idx = r * w + c;
            var v: i64 = 0;
            if op == 0 {
                v = if pixels[idx] >= thresh { 255 } else { 0 };
            } else if op == 1 {
                let p = if pixels[idx] < 0 { 0 } else if pixels[idx] > 255 { 255 } else { pixels[idx] };
                v = 255 - p;
            } else {
                let prev = if c > 0 { pixels[idx - 1] } else { pixels[idx] };
                v = vision_opencv_core::abs_i(pixels[idx] - prev);
            }
            res.out[idx] = v;
            if v > 0 { res.active_pixels += 1; }
        }
    }
    return res;
}
