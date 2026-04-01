
{
	description = "Hyprland on NixOS";
	inputs = {
		nixpkgs.url = "nixpkgs/nixos-unstable";
		
		nix-flatpak.url = "github:gmodena/nix-flatpak";
		
		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs"; 
		};
	};

	outputs = { nixpkgs, home-manager, nix-flatpak, ... }: {
		nixosConfigurations.hyprland-btw = nixpkgs.lib.nixosSystem {
			modules = [
				./configuration.nix
				home-manager.nixosModules.home-manager
				nix-flatpak.nixosModules.nix-flatpak

  				{
    					services.flatpak.enable = true;

    					services.flatpak.packages = [
      						"app.zen_browser.zen"
      						"org.jflap.JFLAP"
      						"org.bluej.BlueJ"
        					"me.proton.Mail"
        					"com.github.tchx84.Flatseal"
        					"md.obsidian.Obsidian"
	    				];
				
					home-manager = {
						useGlobalPkgs = true;
						useUserPackages = true;
						users.santi = import ./home.nix;
						backupFileExtension = "backup";
					};

				}

			];
		};
	
	};
}
