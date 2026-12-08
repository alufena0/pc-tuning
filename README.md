# pc-tuning

Windows scripts, registry files, application configurations, and reference files.

The files are separate. This is an index, not a setup guide. Some scripts contain fixed paths, device IDs, or settings for specific Windows builds.

## System and registry

- [`Android Tweaks.bat`](./Android%20Tweaks.bat): sends settings to an Android device through ADB.
- [`Base Profile.nip`](./Base%20Profile.nip): NVIDIA Profile Inspector profile.
- [`Bat Scripts.bat`](./Bat%20Scripts.bat): batch-based Windows system changes.
- [`Bat Tweaks.bat`](./Bat%20Tweaks.bat): filesystem, storage, and Windows configuration changes.
- [`DISABLEMITIGATIONS.bat`](./DISABLEMITIGATIONS.bat): changes Windows process mitigation settings.
- [`Disable Fullscreen Optimization Globally.bat`](./Disable%20Fullscreen%20Optimization%20Globally.bat): changes the global fullscreen-optimization setting.
- [`Disable Group By.ps1`](./Disable%20Group%20By.ps1): changes Explorer's default grouping behavior and resets its folder view cache.
- [`Disable Ipv6.bat`](./Disable%20Ipv6.bat): disables Teredo, 6to4, and ISATAP tunneling.
- [`Disable Event Trace Sessions.bat`](./Disable%20Event%20Trace%20Sessions.bat): disables selected Event Trace logging sessions.
- [`Disable Logs.bat`](./Disable%20Logs.bat): changes audit policies and disables selected event logs.
- [`Disable Pagefile.ps1`](./Disable%20Pagefile.ps1): disables the pagefile and page combining.
- [`Disable Mitigations.bat`](./Disable%20Mitigations.bat): disables system-wide process mitigations.
- [`Disable Office Telemetry.bat`](./Disable%20Office%20Telemetry.bat): disables selected Office telemetry scheduled tasks.
- [`Disable Safe Mode.bat`](./Disable%20Safe%20Mode.bat): changes the Windows boot configuration related to Safe Mode.
- [`Disable Scheduler Events.bat`](./Disable%20Scheduler%20Events.bat): disables or deletes selected scheduled tasks.
- [`Disable Windows News and Interests-1.ps1`](./Disable%20Windows%20News%20and%20Interests-1.ps1): changes the News and Interests taskbar setting.
- [`Disable Windows News and Interests-2.ps1`](./Disable%20Windows%20News%20and%20Interests-2.ps1): changes the News and Interests setting through a calculated registry value.
- [`Exploit Protection Tweak.bat`](./Exploit%20Protection%20Tweak.bat): changes selected exploit-protection settings for listed applications.
- [`IncreaseNotifications.bat`](./IncreaseNotifications.bat): changes the Windows notification limit.
- [`Network Tweaks.ps1`](./Network%20Tweaks.ps1): network and firewall-related settings.
- [`PS1 Tweaks.ps1`](./PS1%20Tweaks.ps1): PowerShell part of a larger system and device tweak set. Its comments describe a two-pass run followed by importing `Tweaks.reg`.
- [`RWEverything Tweaks.ps1`](./RWEverything%20Tweaks.ps1): applies configured RWEverything settings on AMD systems. Includes verbose and dry-run options.
- [`Set DWM Threads.bat`](./Set%20DWM%20Threads.bat): launches the DWM thread script with elevated permissions.
- [`Set DWM Threads.ps1`](./Set%20DWM%20Threads.ps1): changes priorities of selected Desktop Window Manager threads and suspends selected threads.
- [`Set Display Scaling.bat`](./Set%20Display%20Scaling.bat): changes Windows display scaling registry values.
- [`Set RWEverything Tweaks.bat`](./Set%20RWEverything%20Tweaks.bat): applies the listed RWEverything register writes.
- [`Set SvcHostSplitDisable.bat`](./Set%20SvcHostSplitDisable.bat): writes `SvcHostSplitDisable` values to service registry keys.
- [`Set System Data Anonymizer.bat`](./Set%20System%20Data%20Anonymizer.bat): changes Windows and network identifiers, including machine IDs and adapter addresses.
- [`Set USB Flags.ps1`](./Set%20USB%20Flags.ps1): writes selected values under the USB flags registry key.
- [`Tweaks.reg`](./Tweaks.reg): large collection of Windows registry changes.
- [`Unhide Power Settings.ps1`](./Unhide%20Power%20Settings.ps1): changes power-setting attributes so hidden settings are displayed.

## Checks and diagnostics

- [`Check Bcdedit.bat`](./Check%20Bcdedit.bat): checks BCD boot settings.
- [`Check Bloatware.ps1`](./Check%20Bloatware.ps1): lists enabled Windows features, installed capabilities, and Appx packages.
- [`Check Firewall Rules.ps1`](./Check%20Firewall%20Rules.ps1): displays Windows Defender Firewall rules.
- [`Check Pagefile, Memory Compression, SysMain, Prefetch, Superfetch and DEP.ps1`](./Check%20Pagefile%2C%20Memory%20Compression%2C%20SysMain%2C%20Prefetch%2C%20Superfetch%20and%20DEP.ps1): reports the state of those memory and system features.
- [`Check Providers, NIC, MMAgent, Firewall, WinDef and Logman.ps1`](./Check%20Providers%2C%20NIC%2C%20MMAgent%2C%20Firewall%2C%20WinDef%20and%20Logman.ps1): reports selected network, memory-management, firewall, Defender, and logging settings.
- [`Check RAM.bat`](./Check%20RAM.bat): displays memory-module information and Windows memory totals.
- [`Check Shader Cache and Prefetch.ps1`](./Check%20Shader%20Cache%20and%20Prefetch.ps1): checks selected shader-cache and Prefetch locations.
- [`Get-TheoreticalGpuMemory.ps1`](./Get-TheoreticalGpuMemory.ps1): reads the GPU memory values reported by the graphics driver. It does not report currently free VRAM.
- [`List All Manual Services to .txt File.bat`](./List%20All%20Manual%20Services%20to%20.txt%20File.bat): exports services with Manual startup type.
- [`List All Ready Tasks to .txt File.bat`](./List%20All%20Ready%20Tasks%20to%20.txt%20File.bat): exports scheduled tasks in the Ready state.
- [`List All Running Services to .txt File.bat`](./List%20All%20Running%20Services%20to%20.txt%20File.bat): exports running services.
- [`List All Stopped Services to .txt File.bat`](./List%20All%20Stopped%20Services%20to%20.txt%20File.bat): exports stopped services.
- [`nvidia-smi.bat`](./nvidia-smi.bat): runs NVIDIA-SMI.
- [`USB Latency Analyzer v2 Mariusheier.ps1`](./USB%20Latency%20Analyzer%20v2%20Mariusheier.ps1): displays USB device topology and the connected controller or hub path.

## Devices, power, and drivers

- [`Disable All Device Manager Power Management.ps1`](./Disable%20All%20Device%20Manager%20Power%20Management.ps1): disables selected power-management options across devices.
- [`Disable Allow Files on this Drive to Have Contents Indexed in Addition to File Properties.bat`](./Disable%20Allow%20Files%20on%20this%20Drive%20to%20Have%20Contents%20Indexed%20in%20Addition%20to%20File%20Properties.bat): sets the not-content-indexed attribute on files across the listed drive letters.
- [`Disable DMA Remapping.ps1`](./Disable%20DMA%20Remapping.ps1): changes DMA-remapping registry settings for devices or drivers, depending on the Windows build.
- [`Disable Device Manager Power Saving.ps1`](./Disable%20Device%20Manager%20Power%20Saving.ps1): disables device power-saving and wake settings.
- [`Disable Device to Turn Off This Device to Save Power.ps1`](./Disable%20Device%20to%20Turn%20Off%20This%20Device%20to%20Save%20Power.ps1): disables device power-off and wake options where available.
- [`Disable PnP Powersaving.ps1`](./Disable%20PnP%20Powersaving.ps1): changes power-management settings for USB Plug and Play devices.
- [`Disable USB Powersavings.bat`](./Disable%20USB%20Powersavings.bat): changes USB device power-saving settings.
- [`Remove Ghosts Devices.ps1`](./Remove%20Ghosts%20Devices.ps1): finds and removes non-present devices from Device Manager.
- [`Restart Devices.bat`](./Restart%20Devices.bat): restarts a fixed list of device instances. The IDs refer to specific hardware.
- [`Set HID DriverDate LastByte to 00 Mouse and Keyboard.ps1`](./Set%20HID%20DriverDate%20LastByte%20to%2000%20Mouse%20and%20Keyboard.ps1): changes a registry value for selected HID mouse and keyboard devices.
- [`Set Full Control for Packages Folder.bat`](./Set%20Full%20Control%20for%20Packages%20Folder.bat): changes ownership and permissions on the Windows packages folder.
- [`Set Full Control for nvlddmkm.sys.bat`](./Set%20Full%20Control%20for%20nvlddmkm.sys.bat): changes permissions on the NVIDIA display driver file.

## Network and firewall

- [`Disable Net BIOS.ps1`](./Disable%20Net%20BIOS.ps1): disables NetBIOS over TCP/IP and related WINS settings on network adapters.
- [`Flush DNS.bat`](./Flush%20DNS.bat): flushes DNS and related network caches.
- [`Ipconfig Release.bat`](./Ipconfig%20Release.bat): releases the current DHCP address.
- [`Ipconfig Renew.bat`](./Ipconfig%20Renew.bat): requests a DHCP address.
- [`Reset Network Adapters.bat`](./Reset%20Network%20Adapters.bat): resets network adapters.
- [`Set Firewall Rules.ps1`](./Set%20Firewall%20Rules.ps1): resolves listed Microsoft domains and creates outbound firewall block rules for the returned addresses.
- [`Set Hardening Firewall Rules.ps1`](./Set%20Hardening%20Firewall%20Rules.ps1): downloads IP lists and creates inbound and outbound firewall rules.
- [`Set Unbound Filter.ps1`](./Set%20Unbound%20Filter.ps1): converts entries from the Windows hosts file into an Unbound blocklist.
- [`Toggle Firewall.bat`](./Toggle%20Firewall.bat): toggles the Windows Firewall service or policy state.
- [`Toggle Hosts.bat`](./Toggle%20Hosts.bat): renames hosts to hosts1 to disable it, and back to hosts to enable it.
- [`blocklist.conf`](./blocklist.conf): Unbound local-zone entries.
- [`hosts`](./hosts): hosts file containing domain mappings.
- [`service.conf`](./service.conf): Unbound DNS service configuration, listening on localhost.

## Cleanup and removal

- [`Add Exclusions to Windows Defender.ps1`](./Add%20Exclusions%20to%20Windows%20Defender.ps1): adds listed paths to Microsoft Defender exclusions.
- [`Clear Camera Last Accessed History for Current User.bat`](./Clear%20Camera%20Last%20Accessed%20History%20for%20Current%20User.bat): clears camera-access timestamps for the current user.
- [`Clear Location Last Accessed History for Current User.bat`](./Clear%20Location%20Last%20Accessed%20History%20for%20Current%20User.bat): clears location-access timestamps for the current user.
- [`Clear Microphone Last Accessed History for Current User.bat`](./Clear%20Microphone%20Last%20Accessed%20History%20for%20Current%20User.bat): clears microphone-access timestamps for the current user.
- [`Clear PowerShell.ps1`](./Clear%20PowerShell.ps1): removes PowerShell command history and related session files.
- [`Clear Restore Points.bat`](./Clear%20Restore%20Points.bat): deletes Volume Shadow Copies on the system drive.
- [`Clear Shader Cache.bat`](./Clear%20Shader%20Cache.bat): deletes selected NVIDIA shader-cache folders.
- [`Clear Windows Defender Exclusions.ps1`](./Clear%20Windows%20Defender%20Exclusions.ps1): removes configured Defender exclusions.
- [`Clear Windows Event Viewer Logs.bat`](./Clear%20Windows%20Event%20Viewer%20Logs.bat): clears Windows Event Viewer logs.
- [`Clear Windows Update History.bat`](./Clear%20Windows%20Update%20History.bat): clears Windows Update history data.
- [`Disk Cleanup.bat`](./Disk%20Cleanup.bat): runs Disk Cleanup on the listed drives.
- [`Kill MsMpEng.bat`](./Kill%20MsMpEng.bat): changes a broad set of Microsoft Defender preferences, including several protection and scanning settings.
- [`Kill Razer.bat`](./Kill%20Razer.bat): changes startup settings and stops listed Razer services.
- [`Remove AI Packages.ps1`](./Remove%20AI%20Packages.ps1): removes selected Windows AI-related packages.
- [`Remove Bloatware Packages.ps1`](./Remove%20Bloatware%20Packages.ps1): removes selected built-in Windows packages.
- [`Remove ICC Color Profiles.bat`](./Remove%20ICC%20Color%20Profiles.bat): deletes files from the system color-profile folder.
- [`Remove NVIDIA Bloat.bat`](./Remove%20NVIDIA%20Bloat.bat): stops selected NVIDIA components and removes selected telemetry files.
- [`Remove Razor Game Manager Service.bat`](./Remove%20Razor%20Game%20Manager%20Service.bat): changes the Razer Synapse service dependency and removes the Game Manager service configuration.
- [`Remove Sec Health App.ps1`](./Remove%20Sec%20Health%20App.ps1): removes the Windows Security app package.
- [`Remove Sense Packages Windows 11.ps1`](./Remove%20Sense%20Packages%20Windows%2011.ps1): removes selected Sense client packages. The script checks for Windows 11 build 26100 or later.
- [`Remove Shader Cache e Prefetch.ps1`](./Remove%20Shader%20Cache%20e%20Prefetch.ps1): deletes files from listed shader-cache and Prefetch folders.
- [`Remove StartUp Apps.bat`](./Remove%20StartUp%20Apps.bat): deletes several Windows startup registry keys.
- [`Remove Update Health Tools.bat`](./Remove%20Update%20Health%20Tools.bat): removes Windows Update Health Tools installer and registry entries.

## Repair, reset, and maintenance

- [`Enable Built-In Administrator.bat`](./Enable%20Built-In%20Administrator.bat): enables the built-in Administrator account.
- [`Enable Pagefile.ps1`](./Enable%20Pagefile.ps1): configures a system-managed pagefile.
- [`Enable Safe Mode.bat`](./Enable%20Safe%20Mode.bat): changes the boot configuration to start Windows in Safe Mode.
- [`Optimize Ngen Assemblies.ps1`](./Optimize%20Ngen%20Assemblies.ps1): runs .NET Native Image Generator for installed assemblies.
- [`Rebuild Icon Cache.bat`](./Rebuild%20Icon%20Cache.bat): rebuilds the Windows icon cache.
- [`Repair & Install Dependencies.bat`](./Repair%20%26%20Install%20Dependencies.bat): contains runtime installation and repair commands. Some paths are local to a particular setup.
- [`Repair Epic Online Services.bat`](./Repair%20Epic%20Online%20Services.bat): repairs or reinstalls Epic Online Services.
- [`Repair Rainmeter.bat`](./Repair%20Rainmeter.bat): runs the Rainmeter repair command.
- [`Repair Steam Service.bat`](./Repair%20Steam%20Service.bat): runs the Steam Client Service repair command.
- [`Reset Monitor.ps1`](./Reset%20Monitor.ps1): sends the keyboard shortcut used to reset the graphics driver.
- [`Reset Thumbnail Cache Windows 10.bat`](./Reset%20Thumbnail%20Cache%20Windows%2010.bat): resets the Windows 10 thumbnail cache.
- [`Reset Thumbnail Cache Windows 11.bat`](./Reset%20Thumbnail%20Cache%20Windows%2011.bat): resets the Windows 11 thumbnail cache.
- [`Reset Windows 10-11 Search.ps1`](./Reset%20Windows%2010-11%20Search.ps1): runs Microsoft's Windows Search reset procedure.
- [`Reset Windows Hardware Scoring.bat`](./Reset%20Windows%20Hardware%20Scoring.bat): reruns the Windows System Assessment Tool.
- [`Reset and Rebuild Search Index Windows 10.bat`](./Reset%20and%20Rebuild%20Search%20Index%20Windows%2010.bat): rebuilds the Windows 10 search index.
- [`Reset and Rebuild Search Index Windows 11.bat`](./Reset%20and%20Rebuild%20Search%20Index%20Windows%2011.bat): rebuilds the Windows 11 search index.
- [`Reset and Reregister Windows Update Components Windows 10.bat`](./Reset%20and%20Reregister%20Windows%20Update%20Components%20Windows%2010.bat): resets Windows Update components on Windows 10.
- [`Reset and Reregister Windows Update Components Windows 11.bat`](./Reset%20and%20Reregister%20Windows%20Update%20Components%20Windows%2011.bat): resets Windows Update components on Windows 11.
- [`StartComponentCleanup-Scannow-Chkdsk.bat`](./StartComponentCleanup-Scannow-Chkdsk.bat): groups component, system-file, disk, network, and DLL maintenance commands.
- [`Winget Upgrade.bat`](./Winget%20Upgrade.bat): runs `winget upgrade --include-unknown`.

## Processes, applications, and shortcuts

- [`Kill HardAcc.bat`](./Kill%20HardAcc.bat): runs a set of network, WMI, input-service, and device-related reset commands.
- [`Kill Processes.bat`](./Kill%20Processes.bat): used with a Windhawk taskbar-click mod; plays a short tone and stops a configured list of services.
- [`Restart DWM PID.bat`](./Restart%20DWM%20PID.bat): repeatedly restarts Desktop Window Manager until its process ID meets the script's condition.
- [`Restart Explorer, DWM and Browser.bat`](./Restart%20Explorer%2C%20DWM%20and%20Browser.bat): restarts Explorer, Desktop Window Manager, and selected browsers.
- [`Restart Spotify & EzBlocker.bat`](./Restart%20Spotify%20%26%20EzBlocker.bat): closes and relaunches Spotify and EZBlocker from fixed paths.
- [`RunAsTI.bat`](./RunAsTI.bat): launches commands or files with TrustedInstaller privileges.
- [`Set Memory Leak Trim.ps1`](./Set%20Memory%20Leak%20Trim.ps1): trims working sets of responding processes above the script's memory threshold.
- [`Set Process Priority.ps1`](./Set%20Process%20Priority.ps1): raises the priority of the responding process with the largest working set.
- [`Set Save Contents.ps1`](./Set%20Save%20Contents.ps1): writes a folder structure and selected file contents to a text dump.
- [`Set Shortcut Flags for Chrome.ps1`](./Set%20Shortcut%20Flags%20for%20Chrome.ps1): creates or updates a Chrome shortcut with configured command-line flags.
- [`Set Shortcut Flags for Edge.ps1`](./Set%20Shortcut%20Flags%20for%20Edge.ps1): creates or updates an Edge shortcut with configured command-line flags.
- [`Set Shortcut Params for Epic Games Launcher.ps1`](./Set%20Shortcut%20Params%20for%20Epic%20Games%20Launcher.ps1): creates or updates the Epic Games Launcher shortcut with configured parameters.
- [`Set Shortcut Params for GOG Galaxy.ps1`](./Set%20Shortcut%20Params%20for%20GOG%20Galaxy.ps1): creates a GOG Galaxy shortcut and launcher with GPU use disabled.
- [`Set Shortcut Params for Steam.ps1`](./Set%20Shortcut%20Params%20for%20Steam.ps1): creates or updates a Steam shortcut with configured launch parameters.
- [`Suspend Process.ps1`](./Suspend%20Process.ps1): suspends a selected process.
- [`Toggle ApplicationPreLaunch.ps1`](./Toggle%20ApplicationPreLaunch.ps1): toggles the ApplicationPreLaunch setting.
- [`Toggle DEP.ps1`](./Toggle%20DEP.ps1): toggles Data Execution Prevention through the boot configuration.
- [`Toggle Max Operation API Files.ps1`](./Toggle%20Max%20Operation%20API%20Files.ps1): toggles the `MaxOperationAPIFiles` memory-management value.
- [`Toggle Memory Compression.ps1`](./Toggle%20Memory%20Compression.ps1): toggles memory compression.
- [`Toggle OperationAPI.ps1`](./Toggle%20OperationAPI.ps1): toggles OperationAPI and ApplicationPreLaunch settings.
- [`Toggle PageCombining.ps1`](./Toggle%20PageCombining.ps1): toggles memory page combining.

## Mozilla Firefox

- [`Mozilla Firefox/config.js`](./Mozilla%20Firefox/config.js): Firefox autoconfig entry point.
- [`Mozilla Firefox/defaults/pref/config-prefs.js`](./Mozilla%20Firefox/defaults/pref/config-prefs.js): enables Firefox autoconfiguration preferences.
- [`Mozilla Firefox/distribution/policies.json`](./Mozilla%20Firefox/distribution/policies.json): Firefox enterprise policy settings.
- [`user.js`](./user.js): Firefox profile preferences.
- [`chrome/JS/no_tab_wraparound.uc.js`](./chrome/JS/no_tab_wraparound.uc.js): prevents Ctrl+Tab navigation from wrapping around the tab list.
- [`chrome/iconized_main_menu.css`](./chrome/iconized_main_menu.css): adds icons to Firefox's main menu.
- [`chrome/non_floating_sharp_tabs.css`](./chrome/non_floating_sharp_tabs.css): changes tab shape and spacing.
- [`chrome/photon_tab_separators.css`](./chrome/photon_tab_separators.css): adds separators around tabs.
- [`chrome/playing_icon.css`](./chrome/playing_icon.css): changes the tab icon when media is playing or muted.
- [`chrome/tab_line_loading_indicator.css`](./chrome/tab_line_loading_indicator.css): changes the tab loading indicator.
- [`chrome/tab_separator_lines.css`](./chrome/tab_separator_lines.css): adds lines between tabs.
- [`chrome/tighten_up_menus.css`](./chrome/tighten_up_menus.css): reduces menu spacing.
- [`chrome/userChrome.css`](./chrome/userChrome.css): imports and combines Firefox interface styles.
- [`chrome/userChrome2.css`](./chrome/userChrome2.css): additional Firefox interface styles.
- [`chrome/userContent.css`](./chrome/userContent.css): styles Firefox internal pages.
- [`chrome/utils/boot.sys.mjs`](./chrome/utils/boot.sys.mjs): startup code for the userChromeJS autoconfiguration setup.
- [`chrome/utils/chrome.manifest`](./chrome/utils/chrome.manifest): registers the Firefox chrome resources.
- [`chrome/utils/fs.sys.mjs`](./chrome/utils/fs.sys.mjs): filesystem helpers used by the autoconfiguration scripts.
- [`chrome/utils/module_loader.mjs`](./chrome/utils/module_loader.mjs): loads module-based user scripts.
- [`chrome/utils/uc_api.sys.mjs`](./chrome/utils/uc_api.sys.mjs): userChromeJS API helpers.
- [`chrome/utils/utils.sys.mjs`](./chrome/utils/utils.sys.mjs): shared utilities for the userChromeJS setup.

## NVIDIA Control Panel

- [`NVCP Legacy/NVIDIACorp.NVIDIAControlPanel_8.1.969.0_x64__56jybvy8sckqj.zip`](./NVCP%20Legacy/NVIDIACorp.NVIDIAControlPanel_8.1.969.0_x64__56jybvy8sckqj.zip): NVIDIA Control Panel package archive.
- [`NVCP Legacy/NvidiaInstall.bat`](./NVCP%20Legacy/NvidiaInstall.bat): installs the included NVIDIA Control Panel package.
- [`NVCP Legacy/NvidiaRemove.bat`](./NVCP%20Legacy/NvidiaRemove.bat): removes the included NVIDIA Control Panel package.

## Other files

- [`.gitattributes`](./.gitattributes): Git text-file attributes.
- [`CHEF-KOCH GamingTweaks.pdf`](./CHEF-KOCH%20GamingTweaks.pdf): gaming tweaks reference document.
- [`DPC Latency Checker/a.c`](./DPC%20Latency%20Checker/a.c): C source for the small launcher in this folder.
- [`DPC Latency Checker/a.exe`](./DPC%20Latency%20Checker/a.exe): compiled launcher for `dpclat.exe`.
- [`DPC Latency Checker/dpclat.exe`](./DPC%20Latency%20Checker/dpclat.exe): DPC latency checker utility.
- [`LICENSE`](./LICENSE): repository license file.
- [`Windows telemetry｜sizeof(cat).html`](./Windows%20telemetry%EF%BD%9Csizeof%28cat%29.html): sizeof(cat)’s *Web Browser telemetry - 2025 edition*. [Archive](https://archive.ph/Z3QHy).
- [`blank.ico`](./blank.ico): icon file.
- [`ccleaner.ini`](./ccleaner.ini): CCleaner configuration.
- [`clearNotifications.ps1`](./clearNotifications.ps1): clears Windows notification history for the current user.
- [`docx to txt.py`](./docx%20to%20txt.py): converts DOCX files to plain text.
- [`extract pdf highlights.py`](./extract%20pdf%20highlights.py): extracts PDF highlight annotations.
- [`settings.json`](./settings.json): Visual Studio Code settings file.
- [`txt to mp3.py`](./txt%20to%20mp3.py): converts text files to MP3 using Microsoft Edge's text-to-speech voices.
