const std = @import("std");

const gpa = std.heap.c_allocator;

const Point = extern struct { x: i32, y: i32 };

comptime {
    exportMap("hm", i64, i64);
    exportMap("pm", Point, i64);
}

fn exportMap(comptime prefix: []const u8, comptime K: type, comptime V: type) void {
    const Map = std.AutoHashMap(K, V);

    const api = struct {
        pub fn create() callconv(.c) ?*Map {
            const m = gpa.create(Map) catch return null;
            m.* = Map.init(gpa);
            return m;
        }

        pub fn destroy(m: *Map) callconv(.c) void {
            m.deinit();
            gpa.destroy(m);
        }

        pub fn put(m: *Map, key: K, val: V) callconv(.c) bool {
            m.put(key, val) catch return false;
            return true;
        }

        pub fn get(m: *const Map, key: K, out: *V) callconv(.c) bool {
            out.* = m.get(key) orelse return false;
            return true;
        }

        pub fn get_ptr(m: *const Map, key: K) callconv(.c) ?*V {
            return m.getPtr(key);
        }

        pub fn get_or_put(m: *Map, key: K, found: *bool) callconv(.c) ?*V {
            const r = m.getOrPut(key) catch return null;
            found.* = r.found_existing;
            return r.value_ptr;
        }

        pub fn contains(m: *const Map, key: K) callconv(.c) bool {
            return m.contains(key);
        }

        pub fn remove(m: *Map, key: K) callconv(.c) bool {
            return m.remove(key);
        }

        pub fn fetch_remove(m: *Map, key: K, out: *V) callconv(.c) bool {
            const kv = m.fetchRemove(key) orelse return false;
            out.* = kv.value;
            return true;
        }

        pub fn count(m: *const Map) callconv(.c) u32 {
            return m.count();
        }

        pub fn capacity(m: *const Map) callconv(.c) u32 {
            return m.capacity();
        }

        pub fn ensure_total_capacity(m: *Map, n: u32) callconv(.c) bool {
            m.ensureTotalCapacity(n) catch return false;
            return true;
        }

        pub fn clear_retaining_capacity(m: *Map) callconv(.c) void {
            m.clearRetainingCapacity();
        }

        pub fn clear_and_free(m: *Map) callconv(.c) void {
            m.clearAndFree();
        }

        pub fn next(m: *const Map, cursor: *u32, key: *K, val: *V) callconv(.c) bool {
            var it = m.iterator();
            it.index = cursor.*;
            const e = it.next() orelse return false;
            cursor.* = it.index;
            key.* = e.key_ptr.*;
            val.* = e.value_ptr.*;
            return true;
        }
    };

    for (std.meta.declarations(api)) |name| {
        @export(&@field(api, name), .{ .name = prefix ++ "_" ++ name });
    }
}
