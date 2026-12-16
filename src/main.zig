const rl = @import("raylib");
const Color = @import("color.zig");

/// **InitRL**
/// Inits raylib with opinionated options
///
/// **Parameters**
/// *width*: The width of the Window
/// *height*: The height of the Window
/// *title*: The title of the Window
///
/// **Returns**
/// Returns nothing
fn initRL(width: i32, height: i32, title: [:0]const u8) void {
    rl.setTraceLogLevel(.err);
    rl.initWindow(width, height, title);
    rl.setTargetFPS(60);
    rl.setExitKey(.null); // Disable Exit Key
}

pub fn main() !void {
    initRL(1440, 810, "Raylib Template");
    defer rl.closeWindow();

    while (!rl.windowShouldClose()) {
        // Updates

        rl.beginDrawing();
        defer rl.endDrawing();

        rl.clearBackground(.black);

        // Rendering

    }
}
