{pkgs, ...}: {
  # ============================================================================
  # ThinkPad T480 (i5-8350U · Dual Battery · Intel UHD 620 · NVMe)
  # ============================================================================

  # Enable fan control in thinkpad_acpi for thinkfan
  boot.extraModprobeConfig = ''
    options thinkpad_acpi fan_control=1
  '';

  # Hardware video acceleration (Intel UHD 620 / Kaby Lake-R VA-API)
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      vpl-gpu-rt
    ];
  };
  environment.sessionVariables.LIBVA_DRIVER_NAME = "iHD";

  # ZSWAP compressed RAM cache in front of the NVMe swap partition
  # (evicts cold/incompressible pages to NVMe and preserves hibernation support)
  zramSwap.enable = false;
  boot.kernelParams = [
    "zswap.enabled=1"
    "zswap.compressor=zstd"
    "zswap.max_pool_percent=25"
    "zswap.shrinker_enabled=1"
  ];
  boot.kernel.sysctl = {
    "vm.swappiness" = 60;
    "vm.watermark_boost_factor" = 0;
  };

  # Periodic SSD TRIM & UPower (for WirePlumber/battery telemetry)
  services.fstrim.enable = true;
  services.upower.enable = true;

  # ---------- TLP (Power Management & Dual Battery Thresholds) ----------
  services.power-profiles-daemon.enable = false;
  services.tlp = {
    enable = true;
    settings = {
      CPU_DRIVER_OPMODE_ON_AC = "active";
      CPU_DRIVER_OPMODE_ON_BAT = "active";
      CPU_SCALING_GOVERNOR_ON_AC = "powersave";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
      CPU_ENERGY_PERF_POLICY_ON_AC = "balance_performance";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "balance_power";
      CPU_BOOST_ON_AC = 1;
      CPU_BOOST_ON_BAT = 1;
      CPU_HWP_DYN_BOOST_ON_AC = 1;
      CPU_HWP_DYN_BOOST_ON_BAT = 0;

      PCIE_ASPM_ON_AC = "default";
      PCIE_ASPM_ON_BAT = "powersupersave";
      RUNTIME_PM_ON_AC = "on";
      RUNTIME_PM_ON_BAT = "auto";

      WIFI_PWR_ON_AC = "off";
      WIFI_PWR_ON_BAT = "on";

      SOUND_POWER_SAVE_ON_AC = 0;
      SOUND_POWER_SAVE_ON_BAT = 1;
      SOUND_POWER_SAVE_CONTROLLER = "Y";

      # Keep USB autosuspend on, never suspend USB audio DACs (Jcally JM6 Pro)
      USB_AUTOSUSPEND = 1;
      USB_EXCLUDE_AUDIO = 1;
      NMI_WATCHDOG = 0;

      DEVICES_TO_DISABLE_ON_BAT_NOT_IN_USE = "bluetooth";

      # BAT0 (internal, ~60% health): gentle 75-80%
      START_CHARGE_THRESH_BAT0 = 75;
      STOP_CHARGE_THRESH_BAT0 = 80;
      # BAT1 (external 72Wh, ~100% health): 80-85% for cycle longevity
      START_CHARGE_THRESH_BAT1 = 80;
      STOP_CHARGE_THRESH_BAT1 = 85;
    };
  };

  # ---------- Thinkfan (Quiet T480 Fan Curve) ----------
  services.thinkfan = {
    enable = true;
    sensors = [
      {
        type = "hwmon";
        query = "/sys/devices/platform/coretemp.0/hwmon";
        name = "coretemp";
        indices = [1 2 3 4 5];
      }
    ];
    fans = [
      {
        type = "tpacpi";
        query = "/proc/acpi/ibm/fan";
      }
    ];
    levels = [
      [0 0 52]
      [1 48 58]
      [2 54 64]
      [3 60 70]
      [5 66 76]
      [7 72 82]
      ["level disengaged" 78 32767]
    ];
  };

  # ---------- Throttled (Fixes T480 BIOS 15W/80C Throttling Bug) ----------
  services.throttled = {
    enable = true;
    extraConfig = ''
      [GENERAL]
      Enabled: True
      Sysfs_Power_Path: /sys/class/power_supply/AC*/online
      Autoreload: True

      [BATTERY]
      Update_Rate_s: 30
      PL1_Tdp_W: 25
      PL1_Duration_s: 28
      PL2_Tdp_W: 44
      PL2_Duration_S: 0.002
      Trip_Temp_C: 85
      cTDP: 0
      Disable_BDPROCHOT: False

      [AC]
      Update_Rate_s: 5
      PL1_Tdp_W: 29
      PL1_Duration_s: 28
      PL2_Tdp_W: 44
      PL2_Duration_S: 0.002
      Trip_Temp_C: 95
      HWP_Mode: False
      cTDP: 0
      Disable_BDPROCHOT: False

      [UNDERVOLT.BATTERY]
      CORE: 0
      GPU: 0
      CACHE: 0
      UNCORE: 0
      ANALOGIO: 0

      [UNDERVOLT.AC]
      CORE: 0
      GPU: 0
      CACHE: 0
      UNCORE: 0
      ANALOGIO: 0
    '';
  };
}
