# this only backup the current user data
# will change if I ever use more than one user
{ config, lib, pkgs, ... }:
let
  run-backup = pkgs.writeShellScriptBin "run-backup" ''

    if pgrep -f 'restic' > /dev/null; then
    echo 'restic is already running...' 1>&2
    exit 0
    fi

    set -e

    RESTIC_INCLUDE_FILE=${config.xdg.configHome}/restic/restic_include
    RESTIC_EXCLUDE_FILE=${config.xdg.configHome}/restic/restic_exclude
    RESTIC_ENV_FILE=/persist/secrets/${config.home.username}/restic.env

    source $RESTIC_ENV_FILE

    # check for changes and then prompt if user want to continue
    restic backup -n -vv --files-from $RESTIC_INCLUDE_FILE --exclude-file $RESTIC_EXCLUDE_FILE | grep -v "unchanged "

    read -r -p "Perform backup? [y/n]" response
    response=''${response,,} # tolower
    if [[ $response =~ ^(y| ) ]] || [[ -z $response ]]; then
        restic backup --files-from $RESTIC_INCLUDE_FILE --exclude-file $RESTIC_EXCLUDE_FILE --skip-if-unchanged --tag scripted
        restic forget --prune --keep-hourly 24 --keep-daily 30 --keep-monthly 6 --keep-weekly 4 --keep-yearly 3
    fi
  '';
in
{
  home.packages = [ run-backup pkgs.restic ];

  # backup the persist partition instead
  xdg.configFile."restic/restic_include".text = ''
    /persist/data/home/${config.home.username}

    /persist/firefox/home/${config.home.username}
    /persist/google-chrome/home/${config.home.username}

    /persist/gnome_keyring/home/${config.home.username}
  '';

  xdg.configFile."restic/restic_exclude".text = ''
    /lost+found/**
    /media/**
    /mnt/**
    /proc/**
    /root/**
    /run/**
    /swapfile
    /sys/**
    /tmp/**
    /var/cache/**
    /var/lib/docker/**
    /var/lib/libvirt/**
    /var/lock/**
    /var/log/**
    /var/run/**
    /data/**
    /dev/**
    /**/.git
    /**/__pycache__
    /**/.pixi
    /**/node_modules
    /**/.cache
    /**/site-packages
    /**/.cargo
    /home/*/.ssh/agent


    # google chrome
    /persist/google-chrome/**/Cache
    /persist/google-chrome/**/Code Cache
    /persist/google-chrome/**/GPUCache
    /persist/google-chrome/**/DawnCache
    /persist/google-chrome/**/DawnGraphiteCache
    /persist/google-chrome/**/DawnWebGPUCache
    /persist/google-chrome/**/Service Worker/CacheStorage
    /persist/google-chrome/**/WebStorage/*/CacheStorage
    /persist/google-chrome/**/Service Worker/ScriptCache
    /persist/google-chrome/**/Shared Dictionary/cache
    /persist/google-chrome/**/blob_storage
    /persist/google-chrome/**/ShaderCache
    /persist/google-chrome/**/GrShaderCache
    /persist/google-chrome/**/GraphiteDawnCache
    /persist/google-chrome/**/component_crx_cache
    /persist/google-chrome/**/extensions_crx_cache
    /persist/google-chrome/**/Crashpad
    /persist/google-chrome/**/Safe Browsing
    /persist/google-chrome/**/OptGuideOnDeviceModel
    /persist/google-chrome/**/optimization_guide_model_store
    /persist/google-chrome/**/OnDeviceHeadSuggestModel
    /persist/google-chrome/**/screen_ai
    /persist/google-chrome/**/WidevineCdm
    /persist/google-chrome/**/Singleton*

    # firefox
    /persist/firefox/**/cache2
    /persist/firefox/**/startupCache
    /persist/firefox/**/shader-cache
    /persist/firefox/**/thumbnails
    /persist/firefox/**/safebrowsing
    /persist/firefox/**/storage/temporary
    /persist/firefox/**/crashes
    /persist/firefox/**/minidumps
    /persist/firefox/**/datareporting
    /persist/firefox/**/saved-telemetry-pings
    /persist/firefox/**/gmp-gmpopenh264
    /persist/firefox/**/gmp-widevinecdm
    /persist/firefox/**/weave/logs
    /persist/firefox/**/lock
    /persist/firefox/**/.parentlock
    /persist/firefox/**/Crash Reports
    /persist/firefox/**/Pending Pings


    # home folder
    /persist/data/home/arch/Games
  '';

}
