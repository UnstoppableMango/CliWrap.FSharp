{
  description = "F# bindings for CliWrap";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    systems.url = "github:UnstoppableMango/nix-systems";

    # Keep the tag on the CliWrap PackageReference's version in src/CliWrap.FSharp/CliWrap.FSharp.fsproj.
    cliwrap = {
      url = "github:Tyrrrz/CliWrap/3.10.5";
      flake = false;
    };

    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs = {
        nixpkgs.follows = "nixpkgs";
      };
    };

    mangonix = {
      url = "github:UnstoppableMango/nix";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.treefmt-nix.follows = "treefmt-nix";
      inputs.systems.follows = "systems";
    };
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = import inputs.systems;

      imports = with inputs; [
        mangonix.flakeModules.ci
        systems.flakeModule or { }
        treefmt-nix.flakeModule
      ];

      perSystem =
        { pkgs, lib, ... }:
        let
          dotnet =
            with pkgs.dotnetCorePackages;
            combinePackages [
              sdk_9_0
              sdk_10_0
              sdk_11_0
            ];

          cliwrapFsharp = pkgs.buildDotnetModule rec {
            pname = "CliWrap.FSharp";
            version = (lib.importJSON ./.release-please-manifest.json).".";
            MinVerVersionOverride = version;

            src = lib.cleanSource ./.;
            projectFile = "src/CliWrap.FSharp/CliWrap.FSharp.fsproj";
            nugetDeps = ./src/CliWrap.FSharp/deps.json;

            dotnet-sdk = dotnet;
            dotnet-runtime = pkgs.dotnetCorePackages.runtime_10_0;
            dontPublish = true;
            packNupkg = true;
          };
        in
        {
          packages = {
            inherit cliwrapFsharp;
            default = cliwrapFsharp;
          };

          ci.fixup = {
            runtimeInputs = [
              dotnet
              pkgs.gnumake
              pkgs.jq
            ];
            steps = [
              # Lock files pin the SDK's trimming and AOT packs, so CI must use this SDK.
              "jq --tab --arg v ${pkgs.dotnetCorePackages.sdk_11_0.version} '.sdk.version = $v' global.json > global.json.new"
              "mv global.json.new global.json"
              "make vendor"
              "dotnet restore --force-evaluate"
              "dotnet restore .config/analyzers --force-evaluate"
              "make deps"
            ];
          };

          devShells.default = pkgs.mkShell {
            packages = with pkgs; [
              docker
              dotnet
              fantomas
              gnumake
              nixfmt
              nodejs-slim
            ];
          };

          treefmt.programs = {
            actionlint.enable = true;
            deadnix.enable = true;
            fantomas = {
              enable = true;
              dotnet-sdk = dotnet;
              # Keep the version equal to fantomas in .config/dotnet-tools.json, which CI's format check uses.
              package = pkgs.buildDotnetGlobalTool {
                pname = "fantomas";
                version = "8.1.3";
                nugetHash = "sha256-qEbMjuW7wxJib1aenmWhRFvmYeeeKK8KgYmXK83trD8=";
                dotnet-sdk = dotnet;
                dotnet-runtime = dotnet;
              };
            };
            nixfmt.enable = true;
            statix.enable = true;
            zizmor.enable = true;
          };
        };
    };
}
