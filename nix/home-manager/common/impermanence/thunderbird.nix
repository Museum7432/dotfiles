{ ... }:
{
  programs.thunderbird = {
    enable = true;
  };

  home.persistence."/persist/thunderbird" = {
    directories = [
      ".thunderbird"
    ];
  };
}
