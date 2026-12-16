# Raylib Template

My basic Raylib template using [raylib-zig](https://github.com/raylib-zig/raylib-zig)

## Features

### Extra

All my optional utilities are in the `extra` directory.

#### Color

A small Color utility for hexcodes

**`toRaylib()`**: converts the `Color` to a `rl.Color`

**`fromRaylib()`**: converts the `rl.Color` to a `Color`

**`withAlpha()`**: allows to create an *ARGB* `Color` from *RGB* (*A* = `255` by default)

**`hex()`**: creates an *RGB* `Color` from an hexcode (format `0xRRGGBB`)

**`hexAlpha()`**: creates an *ARGB* `Color` from an hexcode (format `0xAARRGGBB`)

#### Window

A small window utility

- **`default`**: An opinionated default Window
    - *width* = `1440`
    - *height* = `810`
    - *title* = `"Raylib Window"`
    - *bg* = `Color.black`

- **`init()`**: initializes the Window with your parameters

- **`initRL()`**: An opinionated Raylib initialization
    - Sets `TraceLogLevel` to `.err`
    - Sets `targetFPS` to `60`
    - Sets `ExitKey` to `.null`

- **`clear()`**: clears the Window to the background color

- **`close()`**: closes the Window

## Usage

```bash
zig build run
```
