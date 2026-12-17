const std = @import("std");

const MinimumCell = struct {
    const Self = @This();

    x: u16,
    y: u16,

    pub fn update(self: *Self) void {
        _ = self;
    }

    pub fn draw(self: Self) void {
        _ = self;
    }
};

pub fn Grid(comptime Cell: type) type {
    comptime {
        const UpdateFn = fn (*Cell) void;
        const DrawFn = fn (Cell) void;
        if (!@hasDecl(Cell, "update")) {
            @compileError("Cell has to have a `pub fn update(*Cell) void`!");
        } else if (@TypeOf(Cell.update) != UpdateFn) {
            @compileError("Cell.update doesn't have signature `fn (*Cell) void`");
        }

        if (!@hasDecl(Cell, "draw")) {
            @compileError("Cell has to have a `pub fn draw(Cell) void`!");
        } else if (@TypeOf(Cell.draw) != DrawFn) {
            @compileError("Cell.draw doesn't have signature `fn (Cell) void`");
        }

        if (!@hasField(Cell, "x") or !@hasField(Cell, "y")) {
            @compileError("Cell has to have a `x: u16` and a `y: u16`!");
        }
    }

    return struct {
        const Self = @This();

        width: u16,
        height: u16,

        cells: []Cell,

        pub fn initWithDefault(allocator: std.mem.Allocator, width: u16, height: u16, defaultCell: Cell) !Self {
            const cells = try allocator.alloc(Cell, @as(usize, width) * @as(usize, height));
            @memset(cells, defaultCell);

            for (0..height) |y| {
                for (0..width) |x| {
                    cells[y * width + x].x = x;
                    cells[y * width + x].y = y;
                }
            }

            return Self{
                .width = width,
                .height = height,
                .cells = cells,
            };
        }

        pub fn initWithCoords(allocator: std.mem.Allocator, width: u16, height: u16) !Self {
            const InitFn = fn (u16, u16) Cell;
            if (!@hasDecl(Cell, "init")) {
                @compileError("Cell has to have a `pub fn init(u16, u16) Cell`!");
            } else if (@TypeOf(Cell.init) != InitFn) {
                @compileError("Cell.init doesn't have signature `fn (u16, u16) Cell`");
            }

            const cells = try allocator.alloc(Cell, @as(usize, width) * @as(usize, height));

            for (0..height) |y| {
                for (0..width) |x| {
                    cells[y * width + x] = Cell.init(@intCast(x), @intCast(y));
                }
            }

            return Self{
                .width = width,
                .height = height,
                .cells = cells,
            };
        }

        pub fn deinit(self: *Self, allocator: std.mem.Allocator) void {
            allocator.free(self.cells);
        }

        pub fn update(self: *Self) void {
            for (self.cells) |*cell| {
                cell.update();
            }
        }

        pub fn draw(self: Self) void {
            for (self.cells) |cell| {
                cell.draw();
            }
        }

        pub fn getCell(self: Self, x: u16, y: u16) Cell {
            return self.cells[y * self.width + x];
        }
    };
}
