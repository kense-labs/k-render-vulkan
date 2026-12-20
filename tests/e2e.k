import std;
import render_vulkan from "..";

fn main() {
    var s = render_vulkan::VulkanDeviceSpec { api_major: 1, api_minor: 3, queue_count: 2, supported_ext: 7, enabled_ext: 3, device_lost: false };
    let r = render_vulkan::create_device(s);
    assert(r.ok && r.queue_count == 2 && r.active_extensions == 2);

    var bad = render_vulkan::VulkanDeviceSpec { api_major: 1, api_minor: 3, queue_count: 2, supported_ext: 3, enabled_ext: 5, device_lost: false };
    let e = render_vulkan::create_device(bad);
    assert(!e.ok && e.rc == 4);
    assert(render_vulkan::vulkan_diagnostic(e.rc) == "unsupported_device_extension");
    assert(render_vulkan::vulkan_diagnostic(0) == "ok");
    assert(render_vulkan::vulkan_diagnostic(1) == "device_lost");
    assert(render_vulkan::vulkan_diagnostic(2) == "unsupported_vulkan_api_version");
    assert(render_vulkan::vulkan_diagnostic(3) == "invalid_queue_count");
    assert(render_vulkan::vulkan_diagnostic(4) == "unsupported_device_extension");
    assert(render_vulkan::vulkan_diagnostic(99) == "unknown_error");
    var cov_s_1 = render_vulkan::VulkanDeviceSpec { api_major: 1, api_minor: 3, queue_count: 2, supported_ext: 7, enabled_ext: 3, device_lost: true };
    let cov_r_1 = render_vulkan::create_device(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = render_vulkan::VulkanDeviceSpec { api_major: 1, api_minor: 3, queue_count: 0, supported_ext: 7, enabled_ext: 3, device_lost: false };
    let cov_r_2 = render_vulkan::create_device(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 3);
    var cov_v = render_vulkan::VulkanDeviceSpec { api_major: 2, api_minor: 0, queue_count: 2, supported_ext: 7, enabled_ext: 3, device_lost: false };
    let cov_e2 = render_vulkan::create_device(cov_v);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    print("E2E OK");
}
