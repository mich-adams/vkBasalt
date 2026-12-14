{
  lib,
  stdenv,
  glslang,
  meson,
  ninja,
  pkg-config,
  libX11,
  stb,
  spirv-headers,
  vulkan-headers,
  pkgsi686Linux,
  vkbasalt32 ? pkgsi686Linux.callPackage ./default.nix { },
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "vkbasalt";
  version = "0.4.1";

  src = ./.;

  nativeBuildInputs = [
    glslang
    meson
    ninja
    pkg-config
  ];
  buildInputs = [
    libX11
    spirv-headers
    vulkan-headers
    stb
  ];
  mesonFlags = [ "-Dappend_libdir_vkbasalt=true" ];

  postInstall = lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") ''
    install -Dm 644 $src/config/vkBasalt.conf $out/share/vkBasalt/vkBasalt.conf
    # Include 32bit layer in 64bit build
    ln -s ${vkbasalt32}/share/vulkan/implicit_layer.d/00-vkBasalt.json \
      "$out/share/vulkan/implicit_layer.d/00-vkBasalt32.json"
  '';

  # We need to give the different layers separate names or else the loader
  # might try the 32-bit one first, fail and not attempt to load the 64-bit
  # layer under the same name.
  postFixup = ''
    substituteInPlace "$out/share/vulkan/implicit_layer.d/00-vkBasalt.json" \
      --replace-fail "VK_LAYER_VKBASALT_post_processing" "VK_LAYER_VKBASALT_post_processing_${toString stdenv.hostPlatform.parsed.cpu.bits}"
  '';

  meta = {
    description = "Vulkan post processing layer for Linux";
    homepage = "https://github.com/mich-adams/vkBasalt";
    license = lib.licenses.zlib;
    platforms = lib.platforms.linux;
  };
})
