//! # Color
//!
//! A simple color utility for using hexcodes with raylib

const rl = @import("raylib");
const Color = @This();

r: u8,
g: u8,
b: u8,
a: u8 = 255,

pub const black: Color = .hex(0x000000);
pub const white: Color = .hex(0xFFFFFF);
pub const red: Color = .hex(0xFF0000);
pub const green: Color = .hex(0x00FF00);
pub const blue: Color = .hex(0x0000FF);
pub const yellow: Color = .hex(0xFFFF00);
pub const pink: Color = .hex(0xFF00FF);
pub const cyan: Color = .hex(0x00FFFF);

/// **toRaylib**
/// converts the Color to a rl.Color
///
/// **Parameters**
/// *self*: this Color
///
/// **Returns**
/// Returns the rl.Color
pub fn toRaylib(self: Color) rl.Color {
    return .{ .r = self.r, .g = self.g, .b = self.b, .a = self.a };
}

/// **fromRaylib**
/// converts the rl.Color to a Color
///
/// **Parameters**
/// *rlc*: any rl.Color
///
/// **Returns**
/// Returns the Color
pub fn fromRaylib(rlc: rl.Color) Color {
    return .{ .r = rlc.r, .g = rlc.g, .b = rlc.b, .a = rlc.a };
}

/// **withAlpha**
/// create an ARGB version of the RGB color
///
/// **Parameters**
/// *self*: this Color
/// *a*: alpha value (0-255)
///
/// **Returns**
/// Returns the ARGB color
pub fn withAlpha(self: Color, a: u8) Color {
    return .{ .r = self.r, .g = self.g, .b = self.b, .a = a };
}

/// **hex**
/// Creates a color from a hexcode with rgb
///
/// **Parameters**
/// *rgb*: The hexcode in the format 0xRRGGBB
///
/// **Returns**
/// Returns the ARGB color with alpha set to 255
pub fn hex(comptime rgb: u24) Color {
    return .{
        .r = @truncate(rgb >> 16),
        .g = @truncate(rgb >> 8),
        .b = @truncate(rgb),
    };
}

/// **hexAlpha**
/// Creates a color from a hexcode with argb
///
/// **Parameters**
/// *argb*: The hexcode in the format 0xAARRGGBB
///
/// **Returns**
/// Returns the ARGB color
pub fn hexAlpha(comptime argb: u32) Color {
    return .{
        .a = @truncate(argb >> 24),
        .r = @truncate(argb >> 16),
        .g = @truncate(argb >> 8),
        .b = @truncate(argb),
    };
}
