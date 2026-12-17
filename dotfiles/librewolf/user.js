// Dark theme
user_pref('extensions.activeThemeID', 'firefox-compact-dark@mozilla.org');
user_pref('browser.theme.content-theme', 0);
user_pref('browser.theme.toolbar-theme', 0);
user_pref('ui.systemUsesDarkTheme', 1);
user_pref('layout.css.prefers-color-scheme.content-override', 0);
user_pref('privacy.fingerprintingProtection.overrides', '-CSSPrefersColorScheme');
user_pref('toolkit.legacyUserProfileCustomizations.stylesheets', true);
// Performance
user_pref('gfx.webrender.all', true);
user_pref('media.ffmpeg.vaapi.enabled', true);
user_pref('layers.acceleration.force-enabled', true);
user_pref('browser.cache.disk.enable', true);
user_pref('network.http.max-connections', 1800);
user_pref('dom.ipc.processCount', 4);
user_pref('general.smoothScroll', true);
// Keep logins and history between sessions
user_pref('privacy.clearOnShutdown.cookies', false);
user_pref('privacy.clearOnShutdown.history', false);
user_pref('privacy.clearOnShutdown.sessions', false);
user_pref('privacy.clearOnShutdown_v2.cookiesAndStorage', false);
user_pref('privacy.clearOnShutdown_v2.historyFormDataAndDownloads', false);
user_pref('browser.startup.page', 3);
// Cleanliness
user_pref('browser.newtabpage.activity-stream.feeds.topsites', false);
user_pref('browser.toolbars.bookmarks.visibility', 'never');
