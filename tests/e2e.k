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
    print("E2E OK");
}
