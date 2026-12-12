{ lib, pkgs }:
{
  type = "go-release";
  settings = {
    series = lib.versions.majorMinor pkgs.go_latest.version;
    files = {
      source.kind = "source";
      linux-amd64 = {
        kind = "archive";
        os = "linux";
        arch = "amd64";
      };
      linux-arm64 = {
        kind = "archive";
        os = "linux";
        arch = "arm64";
      };
      darwin-arm64 = {
        kind = "archive";
        os = "darwin";
        arch = "arm64";
      };
    };
  };
}
