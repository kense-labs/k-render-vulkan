namespace render_vulkan_core;

import std;

fn valid_vk_version(major: i64, minor: i64) -> bool {
    return major == 1 && minor >= 1 && minor <= 3;
}

fn popcount8(mask: i64) -> i64 {
    var n: i64 = 0;
    for i in 0..8 {
        if ((mask >> i) & 1) == 1 { n += 1; }
    }
    return n;
}
