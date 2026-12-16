const rl = @import("raylib");
const Color = @import("extra/extra.zig").Color;
const Window = @import("extra/extra.zig").Window;
const Rectangle = @import("extra/extra.zig").Rectangle;
pub const Movable = @import("extra/extra.zig").Movable;

pub fn main() !void {
    const win: Window = .default;
    win.initRL();
    defer win.close();

    var r: Rectangle = .initV(
        rl.Vector2{ .x = 100, .y = 100 },
        rl.Vector2{ .x = 100, .y = 100 },
        .hex(0x00FFFF),
    );

    var move: Movable = .init();

    while (!rl.windowShouldClose()) {

        // Updates

        rl.beginDrawing();
        defer rl.endDrawing();

        win.clear();

        // Rendering
        r.draw();
        move.moveCenterFor(&r, rl.Vector2{ .x = 800, .y = 600 }, 10);
    }
}
