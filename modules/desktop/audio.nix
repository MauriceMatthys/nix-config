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

      services.pipewire.wireplumber.extraConfig."51-audio-outputs" = {
        "monitor.alsa.rules" = [
          # Hide the microphone's headphone output (not the mic itself)
          {
            matches = [
              {
                "node.description" = "fifine Microphone Analog Stereo";
                "media.class" = "Audio/Sink";
              }
            ];
            actions.update-props."node.disabled" = true;
          }
          # Prefer the DAC over the onboard and HDMI outputs
          {
            matches = [
              {
                "node.description" = "Fosi Audio K5 Pro Analog Stereo";
                "media.class" = "Audio/Sink";
              }
            ];
            actions.update-props."priority.session" = 2000;
          }
        ];
      };
    };
}
