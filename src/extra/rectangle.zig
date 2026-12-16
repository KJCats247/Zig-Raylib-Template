const rl = @import("raylib");
const std = @import("std");
const Color = @import("color.zig");

const Vec2 = rl.Vector2;

pub const Rectangle = struct {
    pos: Vec2,
    size: Vec2,

    color: Color,

    pub fn init(x: f32, y: f32, width: f32, height: f32, color: Color) Rectangle {
        return Rectangle{
            .pos = Vec2{ .x = x, .y = y },
            .size = Vec2{ .x = width, .y = height },
            .color = color,
        };
    }

    pub fn initV(pos: Vec2, size: Vec2, color: Color) Rectangle {
        return Rectangle{
            .pos = pos,
            .size = size,
            .color = color,
        };
    }

    pub fn draw(self: Rectangle) void {
        rl.drawRectangleV(self.pos, self.size, self.color.toRaylib());
    }

    pub fn getCenter(self: Rectangle) Vec2 {
        return Vec2{
            .x = self.pos.x + self.size.x / 2,
            .y = self.pos.y + self.size.y / 2,
        };
    }
};

pub const Movable = struct {
    start: Vec2 = .zero(),
    target: Vec2 = .zero(),
    duration: f32 = 0,
    elapsed: f32 = 0,

    pub fn init() Movable {
        return .{};
    }

    pub fn moveCenterSpeed(self: *Movable, rect: *Rectangle, target: Vec2, speed: f32) void {
        const targetNew = target.subtract(rect.size.scale(0.5));

        if (targetNew.distance(self.target) > 0.5) {
            self.start = rect.pos;
            self.target = targetNew;
            self.elapsed = 0;

            const dist = self.start.distance(targetNew);
            self.duration = std.math.clamp(dist / speed, 0.2, 1.5);
        }

        if (self.elapsed < self.duration) {
            self.elapsed = @min(self.elapsed + rl.getFrameTime(), self.duration);
            const t = self.elapsed / self.duration;
            const smooth_t = t * t * (3.0 - 2.0 * t);

            rect.pos = self.start.lerp(self.target, smooth_t);
        }
    }

    pub fn moveCenterFor(self: *Movable, rect: *Rectangle, target: Vec2, duration: f32) void {
        const targetNew = target.subtract(rect.size.scale(0.5));

        if (targetNew.distance(self.target) > 0.5) {
            self.start = rect.pos;
            self.target = targetNew;
            self.elapsed = 0;
            self.duration = duration;
        }

        if (self.elapsed < self.duration) {
            self.elapsed = @min(self.elapsed + rl.getFrameTime(), self.duration);
            const t = self.elapsed / self.duration;
            const smooth_t = t * t * (3.0 - 2.0 * t);

            rect.pos = self.start.lerp(self.target, smooth_t);
            rl.drawText(rl.textFormat("Moved for %.1f seconds", .{self.elapsed}), 10, 10, 40, .white);
        }
    }
};
