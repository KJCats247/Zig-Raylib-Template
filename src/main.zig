const rl = @import("raylib");

pub fn main() void {
    rl.setTraceLogLevel(.err);
    rl.initWindow(1440, 810, "Raylib Window");
    defer rl.closeWindow();
    rl.setTargetFPS(60);
    rl.setExitKey(.null);

    var rect = rl.Rectangle.init(100, 100, 100, 100);

    while (!rl.windowShouldClose()) {

        // Updates
        rect.x += 1;
        rect.y += 1;

        rl.beginDrawing();
        defer rl.endDrawing();

        rl.clearBackground(.black);

        // Rendering
        rl.drawRectangleRec(rect, .fromInt(0x00FFFFFF));
    }
}
