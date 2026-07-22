{
	description = "Trix system architecture";
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
	};
	outputs = { self, nixpkgs, home-manager, dms, nixcord, catppuccin, ... }@inputs: {
		nixosConfigurations."trix"  = nixpkgs.lib.nixosSystem {
			system = "x86_64-linux";
      specialArgs = { inherit inputs; };
			modules = [
				./system/configuration.nix
			];
		};
	};
}
