namespace render_vulkan_core;

import std;

inline fn valid_vk_version(major: i64, minor: i64) -> bool {
    return major == 1 && minor >= 1 && minor <= 3;
}

inline fn popcount8(mask: i64) -> i64 {
    var x = mask & 255;
    x = x - ((x >> 1) & 85);
    x = (x & 51) + ((x >> 2) & 51);
    return (x + (x >> 4)) & 15;
}
