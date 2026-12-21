{
  description = "Jatsekku's NixOS flake file. (Dendritic pattern with Den framework)";

  inputs = {
    # Feature-rich, flexible logger utility for bash.
    bash-logger = {
      url = "github:Jatsekku/bash-logger";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Aspect-oriented, context-driven Nix configurations.
    den.url = "github:denful/den";

    # Declarative disk partitioning and formatting using Nix.
    disko = {
      url = "github:nix-community/disko/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Simplify Nix Flakes with the module system.
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    gpu-passthrough = {
      url = "github:Jatsekku/gpu-passthrough";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.bash-logger.follows = "bash-logger";
    };

    # Self-improving AI agent
    hermes-agent = {
      url = "github:lassulus/hermes-agent/fix/nix-patchelf-version";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Manage a user environment using Nix.
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Import all nix files in a directory tree.
    import-tree.url = "github:denful/import-tree";

    nixos-facter-debug = {
      url = "github:Jatsekku/nixos-facter-debug";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.bash-logger.follows = "bash-logger";
    };

    # Nix Packages collection & NixOS.
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-26.11";

    # Configure Neovim with Nix.
    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Install flatpaks declaratively
    nix-flatpak.url = "github:gmodena/nix-flatpak";

    # Higher-level VM managament based on NixVirt
    nix-vm = {
      url = "github:Jatsekku/nixVM";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # LibVirt domain management for Nix.
    nixvirt = {
      url = "github:AshleyYakeley/NixVirt";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Nix User Repository
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Atomic secret provisioning for NixOS based on sops.
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # The formatter multiplexer
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # VFIO stealth tuning for NixOS.
    vfio-stealth = {
      url = "github:Daaboulex/vfio-stealth-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Run Windows apps in Linux
    winapps-nix = {
      url = "github:Jatsekku/winapps-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
