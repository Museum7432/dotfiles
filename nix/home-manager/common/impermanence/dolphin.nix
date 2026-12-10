{ config, pkgs, ... }:
{
  home.packages = with pkgs; [
    kdePackages.dolphin
    kdePackages.qtsvg
    # disable baloo for now
    # kdePackages.baloo
    kdePackages.ark
    kdePackages.ffmpegthumbs
    kdePackages.kio
    kdePackages.kio-fuse
    kdePackages.kio-extras
    kdePackages.kimageformats
    kdePackages.kdegraphics-thumbnailers
    libmtp
  ];

  programs.plasma.enable = true;

  # programs.plasma.configFile."dolphinrc" = {
  #   "ContentDisplay"."UsePermissionsFormat" = "CombinedFormat";

  #   "DetailsMode"."ExpandableFolders" = false;

  #   "General"."FilterBar" = true;
  #   "General"."OpenExternallyCalledFolderInNewTab" = true;
  #   "General"."ShowFullPathInTitlebar" = true;

  #   "InformationPanel"."dateFormat" = "ShortFormat";

  #   "KFileDialog Settings"."Places Icons Auto-resize" = false;
  #   "KFileDialog Settings"."Places Icons Static Size" = 22;

  #   "MainWindow"."MenuBar" = "Disabled";

  #   "PreviewSettings"."Plugins" = "appimagethumbnail,audiothumbnail,glycin-heif,blenderthumbnail,comicbookthumbnail,cursorthumbnail,djvuthumbnail,ebookthumbnail,exrthumbnail,directorythumbnail,fontthumbnail,pothumbnail,heif,imagethumbnail,glycin-image-rs,jpegthumbnail,glycin-jxl,kraorathumbnail,windowsexethumbnail,windowsimagethumbnail,mobithumbnail,opendocumentthumbnail,gsthumbnail,rawthumbnail,glycin-svg,svgthumbnail,ffmpegthumbs";
  # };

  # indexing files
  # programs.plasma.configFile."baloofilerc" = {
  #   "Basic Settings" = {
  #     "Indexing-Enabled" = true;
  #   };
  #   "General" = {
  #     "folders[$e]" = "$HOME/Documents,$HOME/Downloads,$HOME/Pictures,$HOME/Videos";

  #     # Everything else under $HOME is excluded
  #     "exclude folders[$e]" = "$HOME/";
  #   };
  # };

  home.persistence."/persist/dolphin" = {
    directories = [
      ".config/session"
      # ".local/share/baloo"
      ".local/share/dolphin"
      ".local/share/RecentDocuments"
    ];
    files = [
      # kde apps use atomic write to write the config (aka mv into place)
      # but if this files is a bind-mounted file, this will fail (renaming over it will fail)
      # also touch these files after build, as they will be dangling symlink after create
      # and these app won't create those file
      # this manual is unavoidable unless kde apps write their files to thier own folder instead of just dumping it in .congfig

      # {
      #   file = ".config/baloofileinformationrc";
      #   method = "symlink";
      # }

      {
        file = ".config/dolphinrc";
        method = "symlink";
      }
      {
        file = ".local/state/dolphinstaterc";
        method = "symlink";
      }

      {
        file = ".local/share/user-places.xbel";
        method = "symlink";
      }
      {
        file = ".local/share/user-places.xbel.bak";
        method = "symlink";
      }
      {
        file = ".local/share/user-places.tbcache";
        method = "symlink";
      }

      {
        file = ".config/mimeapps.list";
        method = "symlink";
      }
      {
        file = ".config/filetypesrc";
        method = "symlink";
      }
      {
        file = ".config/kdeglobals";
        method = "symlink";
      }

    ];
  };

}
