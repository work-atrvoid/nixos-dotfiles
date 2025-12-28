{
  description = "Locking the entire system by using flake.";

  inputs =  {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser.url = "github:0xc000022070/zen-browser-flake";
    zen-browser.inputs.nixpkgs.follows = "nixpkgs";
    zen-browser.inputs.home-manager.follows = "home-manager";

    nixvim = {
 	 url = "github:nix-community/nixvim/nixos-25.11";
	 inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, zen-browser, ... }@inputs: {
    nixosConfigurations.onix = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./configuration.nix
	home-manager.nixosModules.home-manager{
          home-manager = {
            useGlobalPkgs = true;
	    useUserPackages = true;
	    users.attar = import ./home.nix;
	    backupFileExtension = "backup";
	    extraSpecialArgs = { inherit inputs; };
	  }; 
	}
      ];
    };
  };
}
