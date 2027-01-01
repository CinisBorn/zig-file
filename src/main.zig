const std = @import("std");
const Io = std.Io;

const zig_file = @import("zig_file");

pub fn main(init: std.process.Init) !void {
    const file = try Io.Dir.cwd().openFile(init.io, "test.txt", .{ .mode = .write_only });
    defer file.close(init.io);

    var buf: [1024]u8 = undefined;

    const stdin = Io.File.stdin();
    var reader = stdin.readerStreaming(init.io, &buf);
    const input  = try reader.interface.takeDelimiter('\n') orelse "";
    
    try file.writeStreamingAll(init.io, input);
}
