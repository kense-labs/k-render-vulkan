import std;
import render_vulkan from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let exts: i64[3] = [1, 3, 5];
    for lost in 0..2 {
        for q in 0..2 {
            for ei in 0..3 {
                for minor in 0..2 {
                    let ext = exts[ei];
                    let qc: i64 = if q == 1 { 2 } else { 0 };
                    let m:  i64 = if minor == 1 { 3 } else { 0 };
                    var s = render_vulkan::VulkanDeviceSpec {
                        api_major: 1, api_minor: m, queue_count: qc, supported_ext: 3, enabled_ext: ext, device_lost: lost == 1,
                    };
                    let res = render_vulkan::create_device(s);
                    let exp = (lost == 0) && (m == 3) && (qc > 0) && ((ext & 3) == ext);
                    let post = if exp {
                        res.rc == 0 && res.queue_count == qc
                    } else {
                        res.rc > 0 && res.queue_count == 0
                    };
                    law(idx, exp, res.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
