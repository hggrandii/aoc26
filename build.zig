const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const mod = b.createModule(.{
        .root_source_file = b.path("hm/hm.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });

    const lib = b.addLibrary(.{
        .name = "hm",
        .linkage = .static,
        .root_module = mod,
    });

    b.installArtifact(lib);

    const run = b.step("run", "Build the Zig library, then `swift run` the day given by -Dday=N");
    if (b.option(u8, "day", "Day to run, example = -Dday=2")) |day| {
        const swift = b.addSystemCommand(&.{ "swift", "run", b.fmt("day{d:0>2}", .{day}) });
        swift.setCwd(b.path("."));
        swift.step.dependOn(b.getInstallStep());
        run.dependOn(&swift.step);
    } else {
        run.dependOn(&b.addFail("which day? pass -Dday=N").step);
    }
}
