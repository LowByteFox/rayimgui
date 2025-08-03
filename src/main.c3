module rayimgui;

import cimgui;
import std::io;
import raylib5::rl;

fn int main(String[] args)
{
    rl::setConfigFlags(rl::FLAG_MSAA_4X_HINT | rl::FLAG_VSYNC_HINT | rl::FLAG_WINDOW_RESIZABLE);
    rl::initWindow(800, 450, "Raylib - cImGui");
    rl::setTargetFPS(60);
    rlImGuiSetup(true);
    bool open = true;

    while (!rl::windowShouldClose()) {
        rl::beginDrawing();
        rl::clearBackground((Color) {0x16, 0x16, 0x16, 0xFF});

        rlImGuiBegin();

        if (cimgui::ig_begin("Test Window", &open, cimgui::IM_GUI_WINDOW_FLAGS__NO_RESIZE)) {
            cimgui::ig_text("Hello, World");
            if (cimgui::ig_button("Click me", (ImVec2) { 150, 40 })) {
                io::printn("Hello, World!");
            }
        }
        cimgui::ig_end();

        rlImGuiEnd();

        rl::endDrawing();
    }

    rl::closeWindow();
	return 0;
}
