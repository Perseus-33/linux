{pkgs, ...}: {
  programs.librewolf = {
    enable = true;
    profiles.default = {
      isDefault = true;
      settings = {
        # Dark theme
        "extensions.activeThemeID" = "firefox-compact-dark@mozilla.org";
        "browser.theme.content-theme" = 0;
        "browser.theme.toolbar-theme" = 0;
        "ui.systemUsesDarkTheme" = 1;
        "layout.css.prefers-color-scheme.content-override" = 0;
        "privacy.fingerprintingProtection.overrides" = "-CSSPrefersColorScheme";
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;

        # Performance
        "gfx.webrender.all" = true;
        "media.ffmpeg.vaapi.enabled" = true;
        "layers.acceleration.force-enabled" = true;
        "browser.cache.disk.enable" = true;
        "network.http.max-connections" = 1800;
        "dom.ipc.processCount" = 4;
        "general.smoothScroll" = true;

        # Keep logins and history between sessions
        "privacy.clearOnShutdown.cookies" = false;
        "privacy.clearOnShutdown.history" = false;
        "privacy.clearOnShutdown.sessions" = false;
        "privacy.clearOnShutdown_v2.cookiesAndStorage" = false;
        "privacy.clearOnShutdown_v2.historyFormDataAndDownloads" = false;
        "browser.startup.page" = 3;

        # Cleanliness
        "browser.newtabpage.activity-stream.feeds.topsites" = false;
        "browser.toolbars.bookmarks.visibility" = "never";
      };

      userChrome = ''
        :root { --toolbar-bgcolor:#000 !important; --lwt-accent-color:#000 !important; --toolbar-field-background-color:#111 !important; --arrowpanel-background:#000 !important; --tab-selected-bgcolor:#1a1a1a !important; --toolbar-color:#ddd !important; }
        #navigator-toolbox, #nav-bar, #TabsToolbar, #titlebar, #sidebar-box, toolbar { background:#000 !important; border-color:#222 !important; }
        #urlbar-background { background:#111 !important; border:1px solid #333 !important; }
        .tab-background[selected] { background:#1a1a1a !important; }
      '';

      userContent = ''
        @-moz-document url-prefix(about:), url-prefix(moz-extension:) { :root { --in-content-page-background:#000 !important; --in-content-page-color:#ddd !important; --in-content-box-background:#0a0a0a !important; } body { background:#000 !important; } }
      '';
    };
  };
}
