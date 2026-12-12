{
  lib,
  stdenvNoCC,
  fetchurl,
  testers,
}:
let
  pin = lib.importJSON ../go/hashes.json;
  platforms = {
    x86_64-linux = "linux-amd64";
    aarch64-linux = "linux-arm64";
    aarch64-darwin = "darwin-arm64";
  };
  system = stdenvNoCC.hostPlatform.system;
  platform =
    platforms.${system} or (throw "go-dist: go.dev publishes no archive pinned for ${system}");
in
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "go-dist";
  version = pin.version;
  src = fetchurl {
    url = "https://go.dev/dl/go${finalAttrs.version}.${platform}.tar.gz";
    hash = pin.hashes.${platform};
  };
  dontConfigure = true;
  dontBuild = true;
  dontFixup = true;
  installPhase = ''
    runHook preInstall
    mkdir -p "$out"
    cp -r . "$out"
    runHook postInstall
  '';
  passthru.tests.version = testers.testVersion {
    package = finalAttrs.finalPackage;
    command = "go version";
    version = "go${finalAttrs.version}";
  };
  meta = {
    description = "go.dev's release build of Go, unpatched, for binaries that run outside Nix";
    homepage = "https://go.dev";
    license = lib.licenses.bsd3;
    mainProgram = "go";
    platforms = lib.attrNames platforms;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
})
