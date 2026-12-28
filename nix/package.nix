# The vtailnet binary, built from Cargo.lock alone: no generated Cargo.nix,
# so a dependency bump (equilibrium's, or anyone's) needs no regeneration step.
# build.rs compiles src/*.vlt with Voltaic as a library, so no voltaic binary is
# needed. Consumers (nixos-dotfiles features/fleet/vtailnet.nix) wrap it with the
# policy and the fleet facts.
{
  lib,
  rustPlatform,
  cacert,
}: let
  manifest = (lib.importTOML ../Cargo.toml).package;
in
  rustPlatform.buildRustPackage {
    pname = manifest.name;
    inherit (manifest) version;
    src = lib.fileset.toSource {
      root = ../.;
      fileset = lib.fileset.unions [../Cargo.toml ../Cargo.lock ../build.rs ../src];
    };
    cargoLock.lockFile = ../Cargo.lock;

    # id_effect_platform's reqwest reaches rustls and so aws-lc-sys, which builds its
    # vendored C sources; nixpkgs' cargoUseSystemLibs hook would have it link system
    # libraries that are not in the build inputs.
    dontCargoUseSystemLibs = true;

    # The live client's test talks to a loopback stub over plain HTTP, but reqwest loads
    # the system's CA certificates when the client is built, and the sandbox has none.
    doCheck = true;
    nativeCheckInputs = [cacert];
    preCheck = ''
      export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
    '';

    meta = {
      inherit (manifest) description;
      homepage = manifest.repository;
      license = lib.licenses.mit;
      platforms = lib.platforms.linux;
      mainProgram = "vtailnet";
    };
  }
