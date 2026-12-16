//! # Window
//!
//! A simple window utility for raylib

const rl = @import("raylib");
const Color = @import("color.zig");

const Window = @This();

width: i32,
height: i32,
title: [:0]const u8, // [:0] for c strings

bg: Color = .black,

/// **Default Window**
///
/// *width* = 1440
/// *height* = 810
/// *title* = "Raylib Window"
/// *bg* = Color.black
pub const default = Window{
    .width = 1440,
    .height = 810,
    .title = "Raylib Window",
    .bg = .black,
};

pub fn init(width: i32, height: i32, title: [:0]const u8, bg: Color) Window {
    return Window{
        .width = width,
        .height = height,
        .title = title,
        .bg = bg,
    };
}

/// **InitRL**
/// Inits raylib with opinionated options
///
/// **Parameters**
/// *self*: this Window
///
/// **Returns**
/// Returns nothing
pub fn initRL(self: Window) void {
    rl.setTraceLogLevel(.err);
    rl.initWindow(
        self.width,
        self.height,
        self.title,
    );
    rl.setTargetFPS(60);
    rl.setExitKey(.null); // Disable Exit Key
}

pub fn clear(self: Window) void {
    rl.clearBackground(self.bg.toRaylib());
}

pub fn close(self: Window) void {
    _ = self;
    rl.closeWindow();
}
