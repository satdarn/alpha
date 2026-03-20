const std = @import("std");
const rl = @import("raylib");

const screen_width: u32 = 800;
const screen_height: u32 = 450;
const FPS: u32 = 60;
pub fn main() !void {
    rl.initWindow(screen_width, screen_height, "Alpha");

    const checked = rl.Image.genChecked(2, 2, 1, 1, .red, .green);
    defer checked.unload();
    const texture = try rl.Texture.fromImage(checked);
    defer texture.unload();

    const cube = try rl.loadModelFromMesh(rl.genMeshCube(2.0, 2.0, 2.0));
    defer rl.unloadModel(cube);

    if (cube.materialCount > 0) {
        // Check if maps array has at least 2 slots
        // The map at index 0 is typically the albedo/diffuse map
        cube.materials[0].maps[0].texture = texture;
    }

    //{ { 5.0f, 5.0f, 5.0f }, { 0.0f, 0.0f, 0.0f }, { 0.0f, 1.0f, 0.0f }, 45.0f, 0 };
    var camera: rl.Camera3D = .{
        .position = .{ .x = 5.0, .y = 5.0, .z = 5.0 },
        .target = .{ .x = 0.0, .y = 0.0, .z = 0.0 },
        .up = .{ .x = 0.0, .y = 1.0, .z = 0.0 },
        .fovy = 45.0,
        .projection = .perspective,
    };


    const position: rl.Vector3 = .{ .x = 0.0, .y = 0.0, .z = 0.0 };

    rl.setTargetFPS(FPS);
    while (!rl.windowShouldClose()) {
        rl.updateCamera(&camera, .orbital);
        rl.beginDrawing();
        defer rl.endDrawing();
        rl.clearBackground(.white);
        {
            rl.beginMode3D(camera);
            defer rl.endMode3D();
            rl.drawModel(cube, position, 1.0, .white);
            rl.drawGrid(10, 1.0);
        }
    }
    rl.closeWindow();
}
