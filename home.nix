{ config, pkgs, ... }:
{
	home.username = "santi";
	home.homeDirectory = "/home/santi";
	home.stateVersion = "25.11";
	programs.bash = {
		enable = true;
		shellAliases = {
			btw = "echo i use hprland btw";
		};
		profileExtra = ''
			if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then 
				exec start-hyprland
			fi
		'';
	};
	home.file.".config/waybar".source = ./config/waybar;

}
