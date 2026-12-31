const std = @import("std");
const Io = std.Io;

const zig_file = @import("zig_file");

pub fn main(init: std.process.Init) !void {
    const file = try Io.Dir.cwd().openFile(
        init.io, 
        "test.txt", 
        .{ .mode = .write_only }
    );

    try file.writeStreamingAll(init.io, "Hello World!");
    defer file.close(init.io);
}