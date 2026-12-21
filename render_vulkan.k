namespace render_vulkan;

import std;
import .internal.render_vulkan_core;

struct VulkanDeviceSpec {
    api_major:     i64  = 1,
    api_minor:     i64  = 3,
    queue_count:   i64  = 2,
    supported_ext: i64  = 7,
    enabled_ext:   i64  = 3,
    device_lost:   bool = false,
}

struct VulkanDevice {
    ok:                bool = false,
    rc:                i64  = 0,
    queue_count:       i64  = 0,
    active_extensions: i64  = 0,
}

inline fn vulkan_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "device_lost"; }
    if rc == 2 { return "unsupported_vulkan_api_version"; }
    if rc == 3 { return "invalid_queue_count"; }
    if rc == 4 { return "unsupported_device_extension"; }
    return "unknown_error";
}

inline fn create_device(req: VulkanDeviceSpec&) -> VulkanDevice {
    if req.device_lost {
        return VulkanDevice { ok: false, rc: 1, .. };
    }
    if !render_vulkan_core::valid_vk_version(req.api_major, req.api_minor) {
        return VulkanDevice { ok: false, rc: 2, .. };
    }
    if req.queue_count <= 0 || req.queue_count > 8 {
        return VulkanDevice { ok: false, rc: 3, .. };
    }
    if (req.enabled_ext & req.supported_ext) != req.enabled_ext {
        return VulkanDevice { ok: false, rc: 4, .. };
    }
    return VulkanDevice {
        ok:                true,
        rc:                0,
        queue_count:       req.queue_count,
        active_extensions: render_vulkan_core::popcount8(req.enabled_ext),
    };
}
