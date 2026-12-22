//! Stub graphics backend accessor.
//!
//! This backend just creates a simple native window without setting up any portable graphics API.

const pugl = @import("pugl");
const errFromStatus = pugl.utils.errFromStatus;
const c = @import("c");

const Stub = @This();

backend: *const c.PuglBackend,

pub fn init() Stub {
    return .{
        .backend = @ptrCast(c.puglStubBackend().?),
    };
}
