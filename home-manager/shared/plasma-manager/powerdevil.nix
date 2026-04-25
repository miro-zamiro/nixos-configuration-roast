{ config, lib, ... }:

{
  programs.plasma = {
    powerdevil = {
      AC = {
        autoSuspend = {
          idleTimeout = 43200; #12h
          action = "hibernate";
        };
        dimDisplay = {
          enable = true;
          idleTimeout = 300; #5m
        };
        turnOffDisplay = {
          idleTimeout = 600; #10m
          idleTimeoutWhenLocked = 30; #30s
        };
        powerButtonAction = "shutDown";
        powerProfile = "performance";
      };

      battery = {
        autoSuspend = {
          idleTimeout = 1800; #30m
          action = "hibernate";
        };
        dimDisplay = {
          enable = true;
          idleTimeout = 300; #5m
        };
        turnOffDisplay = {
          idleTimeout = 600; #10m
          idleTimeoutWhenLocked = 30; #30s
        };
        powerButtonAction = "shutDown";
        powerProfile = "balanced";
      };

      batteryLevels = {
        lowLevel = 25;
        criticalLevel = 5;
        criticalAction = "hibernate";
      };
      lowBattery = {
        autoSuspend = {
          idleTimeout = 600; #10m
          action = "hibernate";
        };
        dimDisplay = {
          enable = true;
          idleTimeout = 120; #2m
        };
        turnOffDisplay = {
          idleTimeout = 240; #4m
          idleTimeoutWhenLocked = 30; #30s
        };
        displayBrightness = 5;
        powerButtonAction = "shutDown";
        powerProfile = "powerSaving";
      };
    };
  };
}