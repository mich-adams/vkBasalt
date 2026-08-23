{
  pkgs ? import <nixpkgs> { config.allowUnfree = true; },
}:
let
packages = with pkgs; [
    clang
    clang-tools
    pkg-config
    vulkan-loader
    vulkan-headers
    vulkan-validation-layers
    vkmark
    vulkan-tools-lunarg
    spirv-headers
    meson
    glslang
    ninja
    glsl_analyzer
    glslviewer
];
in
pkgs.mkShell {
inherit packages;
  name = "vkBasalt";
  ENABLE_VKBASALT = 1;
  VKBASALT_CONFIG_FILE = ./config/vkBasalt.conf;
  VKBASALT_LOG_LEVEL = "trace";
  LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath packages;
}
