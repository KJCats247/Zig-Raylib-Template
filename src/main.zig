const rl = @import("raylib");
const Color = @import("extra/extra.zig").Color;
const Window = @import("extra/extra.zig").Window;

pub fn main() !void {
    const win: Window = .default;
    win.initRL();
    defer win.close();

    while (!rl.windowShouldClose()) {

        // Updates

        rl.beginDrawing();
        defer rl.endDrawing();

        win.clear();

        // Rendering

    }
}
