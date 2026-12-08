{ stdenvNoCC, stdenv, fetchurl, autoPatchelfHook }:

# Unity CLI, packaged from Unity's prebuilt binary.
# Run ./update.sh to bump version and sha256 to the latest stable release.
stdenvNoCC.mkDerivation rec {
  pname = "unity-cli";
  version = "1.3.0";

  src = fetchurl {
    url = "https://public-cdn.cloud.unity3d.com/hub/prod/cli/${version}/unity-linux-x64";
    sha256 = "6b2e2faf63b068d0b46316bf6a98c81fb1402b7b3587f55dd5d70e25f3c38fd0";
  };

  dontUnpack = true;
  nativeBuildInputs = [ autoPatchelfHook ];
  buildInputs = [ stdenv.cc.cc.lib ]; # libgcc_s

  installPhase = ''
    install -Dm755 $src $out/bin/unity
  '';
}
