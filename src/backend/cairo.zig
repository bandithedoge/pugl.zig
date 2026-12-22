//! Cairo graphics support.

const c = @import("c");

const Cairo = @This();

backend: *const c.PuglBackend,

pub fn init() Cairo {
    return .{
        .backend = @ptrCast(c.puglCairoBackend().?),
    };
}
