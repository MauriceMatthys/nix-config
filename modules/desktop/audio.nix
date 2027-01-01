{
  flake.modules.nixos.audio =
    { pkgs, ... }:

    {
      security.rtkit.enable = true;

      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        # jack.enable = true; # deprecated
        wireplumber.enable = true;
      };

      # No EasyEffects: Serpantinum's audio engine (serpantinum-audio) does the
      # equalizer and is started by the shell.
      environment.systemPackages = with pkgs; [
        pavucontrol
      ];
    };
}
