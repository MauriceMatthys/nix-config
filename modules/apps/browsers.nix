{ config, ... }:

{
  flake.modules.nixos.browsers.imports = [
    config.flake.modules.nixos.flatpak
    {
      services.flatpak.packages = [
        "app.zen_browser.zen" # Zen Browser
      ];
    }
    (
      { pkgs, ... }:

      {
        programs.firefox = {
          enable = true;
          policies = {
            DisableTelemetry = true;
            DisableFirefoxStudies = true;
            EnableTrackingProtection = {
              Value = true;
              Locked = true;
              Cryptomining = true;
              Fingerprinting = true;
            };
            DisablePocket = true;
            PasswordManagerEnabled = false;
          };
        };

        programs.brave = {
          enable = true;
          package = pkgs.brave-origin;

          policies = {
            # Privacy and telemetry
            BraveP3AEnabled = false;
            BraveStatsPingEnabled = false;
            BraveWebDiscoveryEnabled = false;
            UserFeedbackAllowed = false;

            # Remove unnecessary features
            BraveRewardsDisabled = true;
            BraveWalletDisabled = true;
            BraveAIChatEnabled = false;
            BraveNewsDisabled = true;
            BraveTalkDisabled = true;
            BraveVPNDisabled = true;
            IPFSEnabled = false;

            # Security
            DefaultNotificationsSetting = 2;
            DefaultGeolocationSetting = 2;
            DefaultPopupsSetting = 3;

            # Privacy protections
            BraveGlobalPrivacyControlEnabled = true;
            BraveDebouncingEnabled = true;
            BraveTrackingQueryParametersFilteringEnabled = true;

            # Browser behavior
            ShowFullUrlsInAddressBar = true;
            PromptForDownloadLocation = true;
          };
        };

        environment.systemPackages = [ pkgs.ungoogled-chromium ];
      }
    )
  ];
}
