const std = @import("std");
const rl = @import("raylib");

const screen_width: u32 = 800;
const screen_height: u32 = 450;
const FPS: u32 = 60;
pub fn main() !void {
    rl.initWindow(screen_width, screen_height, "Alpha");
    rl.setTargetFPS(FPS);
    while (!rl.windowShouldClose()) {
        rl.beginDrawing();
        rl.clearBackground(.white);
        rl.drawText("First window", 190, 200, 20, .light_gray);
        rl.endDrawing();
    }
    rl.closeWindow();
}
