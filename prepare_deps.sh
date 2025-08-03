#!/bin/sh

WORKDIR="$(pwd)"

cd /tmp
git clone --depth 1 --recursive https://github.com/cimgui/cimgui.git
cd cimgui
make static  
cp libcimgui.a "$WORKDIR/clibs"

cd /tmp
git clone --depth 1 https://github.com/raylib-extras/rlImGui.git
cd rlImGui
git clone --depth 1 https://github.com/raysan5/raylib.git
c++ -DNO_FONT_AWESOME -I../cimgui/imgui -c rlImGui.cpp -o rlImGui.o
ar rcs librlimgui.a rlImGui.o
cp librlimgui.a "$WORKDIR/clibs"
