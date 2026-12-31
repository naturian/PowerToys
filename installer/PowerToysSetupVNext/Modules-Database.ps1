<#
Zentrale Modul-Datenbank fuer den konfigurierbaren minimierten Installer.
EINZIGE Wahrheitsquelle: Filter, Runner-Liste, Dashboard-Filter und WiX leiten sich hieraus ab.

Pro Modul:
  ModuleTypes   : ManagedCommon.ModuleType-Namen (fuer das Settings-Dashboard). Meist 1; MouseUtils = 5.
  RunnerDlls    : Eintraege fuer die knownModules-Liste des Runners (Pfad wie im Original).
  FilterPatterns: Datei-Globs, die AUSSCHLIESSLICH zu diesem Modul gehoeren (Release-/WinUI3Apps-Wurzel).
  WixGroups     : WiX-ComponentGroup-IDs, die bei Auswahl in Product.wxs referenziert werden.
                  Bei nicht leerer Liste muss <Modulschluessel>.wxs existieren; das WiX-Projekt wird daraus erzeugt.
  NeedsMonaco   : $true, wenn das Modul die Monaco-Editor-Assets braucht (Peek, RegistryPreview, FEP).
  Buildable     : $false = laesst sich in dieser Umgebung nicht bauen (nicht waehlbar).
  Note          : Hinweis.
#>

$ModuleDatabase = [ordered]@{
    # ---- Ohne eigene WiX-Gruppe (Binaries kommen aus dem Catch-all) ----
    'FancyZones'          = @{ ModuleTypes=@('FancyZones');       RunnerDlls=@('PowerToys.FancyZonesModuleInterface.dll'); FilterPatterns=@('PowerToys.FancyZones*','FancyZonesCLI*'); WixGroups=@(); NeedsMonaco=$false; Buildable=$true }
    'AlwaysOnTop'         = @{ ModuleTypes=@('AlwaysOnTop');      RunnerDlls=@('PowerToys.AlwaysOnTopModuleInterface.dll'); FilterPatterns=@('PowerToys.AlwaysOnTop*'); WixGroups=@(); NeedsMonaco=$false; Buildable=$true }
    'CropAndLock'         = @{ ModuleTypes=@('CropAndLock');      RunnerDlls=@('PowerToys.CropAndLockModuleInterface.dll'); FilterPatterns=@('PowerToys.CropAndLock*'); WixGroups=@(); NeedsMonaco=$false; Buildable=$true }
    'TextExtractor'       = @{ ModuleTypes=@('PowerOCR');         RunnerDlls=@('PowerToys.PowerOCRModuleInterface.dll'); FilterPatterns=@('PowerToys.PowerOCR*'); WixGroups=@(); NeedsMonaco=$false; Buildable=$true; Note='Das Modul-Interface bleibt im Root; die WinUI-3-Anwendung liegt unter WinUI3Apps/PowerToys.PowerOCR.exe.' }
    'QuickAccent'         = @{ ModuleTypes=@('PowerAccent');      RunnerDlls=@('PowerToys.PowerAccentModuleInterface.dll'); FilterPatterns=@('PowerToys.PowerAccent*'); WixGroups=@(); NeedsMonaco=$false; Buildable=$true }
    'ScreenRuler'         = @{ ModuleTypes=@('MeasureTool');      RunnerDlls=@('WinUI3Apps/PowerToys.MeasureToolModuleInterface.dll'); FilterPatterns=@('PowerToys.MeasureTool*'); WixGroups=@(); NeedsMonaco=$false; Buildable=$true }
    'GrabAndMove'         = @{ ModuleTypes=@('GrabAndMove');      RunnerDlls=@('PowerToys.GrabAndMoveModuleInterface.dll'); FilterPatterns=@('PowerToys.GrabAndMove*'); WixGroups=@(); NeedsMonaco=$false; Buildable=$true }
    'ZoomIt'              = @{ ModuleTypes=@('ZoomIt');           RunnerDlls=@('PowerToys.ZoomItModuleInterface.dll'); FilterPatterns=@('PowerToys.ZoomIt*','ZoomIt*'); WixGroups=@(); NeedsMonaco=$false; Buildable=$true; Note='ZoomIt.exe und das Modul-Interface kommen aus dem Catch-all. ZoomItSettingsInterop.dll bleibt immer als Settings-Abhaengigkeit erhalten.' }
    'MouseUtils'          = @{ ModuleTypes=@('CursorWrap','FindMyMouse','MouseHighlighter','MouseJump','MousePointerCrosshairs'); RunnerDlls=@('PowerToys.CursorWrap.dll','PowerToys.FindMyMouse.dll','PowerToys.MouseHighlighter.dll','WinUI3Apps/PowerToys.MouseJump.dll','PowerToys.MousePointerCrosshairs.dll'); FilterPatterns=@('PowerToys.CursorWrap*','PowerToys.FindMyMouse*','PowerToys.MouseHighlighter*','PowerToys.MouseJump*','PowerToys.MousePointerCrosshairs*'); WixGroups=@(); NeedsMonaco=$false; Buildable=$true; Note='Mausdienstprogramme (5 Werkzeuge in einer Gruppe). MouseJump.Common.dll bleibt immer (Settings-Abhaengigkeit).' }
    'WindowHopper'        = @{ ModuleTypes=@('AltWindowCycle');   RunnerDlls=@('PowerToys.AltWindowCycle.dll'); FilterPatterns=@('PowerToys.AltWindowCycle*'); WixGroups=@(); NeedsMonaco=$false; Buildable=$true; Note='Window Hopper; interner Modulname AltWindowCycle.' }

    # ---- Mit eigener WiX-Gruppe ----
    'Workspaces'          = @{ ModuleTypes=@('Workspaces');       RunnerDlls=@('PowerToys.WorkspacesModuleInterface.dll'); FilterPatterns=@('PowerToys.Workspaces*'); WixGroups=@('WorkspacesComponentGroup'); NeedsMonaco=$false; Buildable=$true; Note='Editor, Launcher-UI und Assets liegen seit 0.103 unter WinUI3Apps/; Modul-Interface, Launcher, Arranger, SnapshotTool und CLI bleiben im Root.' }
    'ImageResizer'        = @{ ModuleTypes=@('ImageResizer');     RunnerDlls=@('WinUI3Apps/PowerToys.ImageResizerExt.dll'); FilterPatterns=@('PowerToys.ImageResizer*'); WixGroups=@('ImageResizerComponentGroup'); NeedsMonaco=$false; Buildable=$true }
    'FileLocksmith'       = @{ ModuleTypes=@('FileLocksmith');    RunnerDlls=@('WinUI3Apps/PowerToys.FileLocksmithExt.dll'); FilterPatterns=@('PowerToys.FileLocksmith*','FileLocksmithCLI*'); WixGroups=@('FileLocksmithComponentGroup'); NeedsMonaco=$false; Buildable=$true }
    'PowerRename'         = @{ ModuleTypes=@('PowerRename');      RunnerDlls=@('WinUI3Apps/PowerToys.PowerRenameExt.dll'); FilterPatterns=@('PowerToys.PowerRename*'); WixGroups=@('PowerRenameComponentGroup'); NeedsMonaco=$false; Buildable=$true }
    'Peek'                = @{ ModuleTypes=@('Peek');             RunnerDlls=@('WinUI3Apps/PowerToys.Peek.dll'); FilterPatterns=@('PowerToys.Peek.*','PowerToys.Peek.UI*'); WixGroups=@('PeekComponentGroup'); NeedsMonaco=$true; Buildable=$true }
    'ColorPicker'         = @{ ModuleTypes=@('ColorPicker');      RunnerDlls=@('PowerToys.ColorPicker.dll'); FilterPatterns=@('PowerToys.ColorPicker*'); WixGroups=@('ColorPickerComponentGroup'); NeedsMonaco=$false; Buildable=$true; Note='Das Modul-Interface bleibt im Root; Anwendung und Assets liegen unter WinUI3Apps/.' }
    'Awake'               = @{ ModuleTypes=@('Awake');            RunnerDlls=@('PowerToys.AwakeModuleInterface.dll'); FilterPatterns=@('PowerToys.Awake*','Awake.ModuleServices*'); WixGroups=@('AwakeComponentGroup'); NeedsMonaco=$false; Buildable=$true }
    'Hosts'               = @{ ModuleTypes=@('Hosts');            RunnerDlls=@('WinUI3Apps/PowerToys.HostsModuleInterface.dll'); FilterPatterns=@('PowerToys.Hosts*'); WixGroups=@('HostsComponentGroup'); NeedsMonaco=$false; Buildable=$true }
    'KeyboardManager'     = @{ ModuleTypes=@('KeyboardManager');  RunnerDlls=@('PowerToys.KeyboardManager.dll'); FilterPatterns=@('PowerToys.KeyboardManager*'); WixGroups=@('KeyboardManagerComponentGroup'); NeedsMonaco=$false; Buildable=$true }
    'EnvironmentVariables'= @{ ModuleTypes=@('EnvironmentVariables'); RunnerDlls=@('WinUI3Apps/PowerToys.EnvironmentVariablesModuleInterface.dll'); FilterPatterns=@('PowerToys.EnvironmentVariables*'); WixGroups=@('EnvironmentVariablesComponentGroup'); NeedsMonaco=$false; Buildable=$true }
    'RegistryPreview'     = @{ ModuleTypes=@('RegistryPreview');  RunnerDlls=@('WinUI3Apps/PowerToys.RegistryPreviewExt.dll'); FilterPatterns=@('PowerToys.RegistryPreview*'); WixGroups=@('RegistryPreviewComponentGroup'); NeedsMonaco=$true; Buildable=$true }
    'ShortcutGuide'       = @{ ModuleTypes=@('ShortcutGuide');    RunnerDlls=@('WinUI3Apps/PowerToys.ShortcutGuideModuleInterface.dll'); FilterPatterns=@('PowerToys.ShortcutGuide*'); WixGroups=@('ShortcutGuideComponentGroup'); NeedsMonaco=$false; Buildable=$true }
    'MouseWithoutBorders' = @{ ModuleTypes=@('MouseWithoutBorders'); RunnerDlls=@('PowerToys.MouseWithoutBordersModuleInterface.dll'); FilterPatterns=@('PowerToys.MouseWithoutBorders*'); WixGroups=@('MouseWithoutBordersComponentGroup'); NeedsMonaco=$false; Buildable=$true }
    'AdvancedPaste'       = @{ ModuleTypes=@('AdvancedPaste');    RunnerDlls=@('PowerToys.AdvancedPasteModuleInterface.dll'); FilterPatterns=@('PowerToys.AdvancedPaste*'); WixGroups=@('AdvancedPasteComponentGroup'); NeedsMonaco=$false; Buildable=$true }
    'NewPlus'             = @{ ModuleTypes=@('NewPlus');          RunnerDlls=@('WinUI3Apps/PowerToys.NewPlus.ShellExtension.dll'); FilterPatterns=@('PowerToys.NewPlus*','NewPlus*'); WixGroups=@('NewPlusComponentGroup','NewPlusTemplatesComponentGroup'); NeedsMonaco=$false; Buildable=$true }
    'PowerDisplay'        = @{ ModuleTypes=@('PowerDisplay');     RunnerDlls=@('PowerToys.PowerDisplayModuleInterface.dll'); FilterPatterns=@('PowerToys.PowerDisplay.*','PowerToys.PowerDisplayModuleInterface*'); WixGroups=@('PowerDisplayComponentGroup'); NeedsMonaco=$false; Buildable=$true; Note='PowerDisplay.Models.dll bleibt immer (Settings-Abhaengigkeit).' }
    'LightSwitch'         = @{ ModuleTypes=@('LightSwitch');      RunnerDlls=@('PowerToys.LightSwitchModuleInterface.dll'); FilterPatterns=@('PowerToys.LightSwitch*'); WixGroups=@('LightSwitchComponentGroup'); NeedsMonaco=$false; Buildable=$true }
    'FileExplorerPreview' = @{ ModuleTypes=@();                   RunnerDlls=@('PowerToys.powerpreview.dll'); FilterPatterns=@('PowerToys.powerpreview*','PowerToys.Markdown*','PowerToys.Svg*','PowerToys.Pdf*','PowerToys.Gcode*','PowerToys.Bgcode*','PowerToys.Qoi*','PowerToys.Stl*','PowerToys.MonacoPreviewHandler*'); WixGroups=@('FileExplorerPreviewComponentGroup'); NeedsMonaco=$true; Buildable=$true; Note='Datei-Explorer-Vorschauhandler. Achtung: liefert auch die Monaco-Assets, die Peek braucht.' }

    # ---- Noch nicht in die Minimal-Pipeline integriert ----
    'AutoHideCursor'      = @{ ModuleTypes=@('AutoHideCursor');   RunnerDlls=@('PowerToys.AutoHideCursor.dll'); FilterPatterns=@('PowerToys.AutoHideCursor*'); WixGroups=@(); NeedsMonaco=$false; Buildable=$false; Note='Neues Upstream-Mauswerkzeug; nicht Teil der freigegebenen fuenf Mausdienstprogramme.' }
    'MouseButtonLock'     = @{ ModuleTypes=@('MouseButtonLock');  RunnerDlls=@('PowerToys.MouseButtonLock.dll'); FilterPatterns=@('PowerToys.MouseButtonLock*'); WixGroups=@(); NeedsMonaco=$false; Buildable=$false; Note='Neues Upstream-Mauswerkzeug; nicht Teil der freigegebenen fuenf Mausdienstprogramme.' }
    'CmdPal'              = @{ ModuleTypes=@('CmdPal');           RunnerDlls=@('PowerToys.CmdPalModuleInterface.dll'); FilterPatterns=@('PowerToys.CmdPal*','Microsoft.CmdPal*','Microsoft.CommandPalette*','CmdPal*'); WixGroups=@('CmdPalComponentGroup'); NeedsMonaco=$false; Buildable=$false; Note='Command Palette: MSIX/AOT-Paketierung ist noch nicht in die Minimal-Pipeline integriert.' }
    'CmdNotFound'         = @{ ModuleTypes=@();                   RunnerDlls=@('PowerToys.CmdNotFoundModuleInterface.dll'); FilterPatterns=@('PowerToys.CmdNotFound*'); WixGroups=@(); NeedsMonaco=$false; Buildable=$false; Note='Command Not Found: PowerShell-Modul und Installer-Custom-Actions sind noch nicht in die konfigurierbare Pipeline integriert.' }
    'Run'                 = @{ ModuleTypes=@('PowerLauncher');    RunnerDlls=@('PowerToys.Launcher.dll'); FilterPatterns=@('PowerToys.PowerLauncher*','PowerToys.Launcher*','PowerLauncher*','Wox.*'); WixGroups=@('RunComponentGroup'); NeedsMonaco=$false; Buildable=$false; Note='PowerToys Run: tiefe Kopplung an Resources.wxs/RunPlugins; im minimierten Setup derzeit nicht unterstuetzt.' }
}

# Rekursiv zu entfernende Ausgabeordner. Exakte Namen; gemeinsam benoetigte
# Verzeichnisse (etwa Monaco fuer Peek) stehen bewusst nicht hier.
$ModuleFilterDirectories = @{
    'FancyZones'=@('FancyZones','FancyZonesXAML')
    'AlwaysOnTop'=@('AlwaysOnTop','AlwaysOnTopXAML')
    'CropAndLock'=@('CropAndLock','CropAndLockXAML')
    'TextExtractor'=@('PowerOCR','PowerOCRXAML')
    'QuickAccent'=@('PowerAccent','PowerAccentXAML')
    'ScreenRuler'=@('MeasureTool','MeasureToolXAML')
    'GrabAndMove'=@('GrabAndMove')
    'MouseUtils'=@('CursorWrap','FindMyMouse','MouseHighlighter','MouseJump','MousePointerCrosshairs')
    'AutoHideCursor'=@('AutoHideCursor')
    'MouseButtonLock'=@('MouseButtonLock')
    'WindowHopper'=@('AltWindowCycle')
    'Workspaces'=@('Workspaces','WorkspacesXAML')
    'ImageResizer'=@('ImageResizer','ImageResizerXAML')
    'FileLocksmith'=@('FileLocksmith','FileLocksmithXAML')
    'PowerRename'=@('PowerRename','PowerRenameXAML')
    'Peek'=@('Peek','PeekXAML','Peek.FilePreviewer')
    'ColorPicker'=@('ColorPicker','ColorPickerXAML')
    'Awake'=@('Awake','AwakeXAML')
    'Hosts'=@('Hosts','HostsXAML','PowerToys.HostsUILib')
    'KeyboardManager'=@('KeyboardManager','KeyboardManagerEngine','KeyboardManagerEditor','KeyboardManagerEditorXAML')
    'EnvironmentVariables'=@('EnvironmentVariables','EnvironmentVariablesXAML','PowerToys.EnvironmentVariablesUILib')
    'RegistryPreview'=@('RegistryPreview','RegistryPreviewXAML','PowerToys.RegistryPreviewUILib')
    'ShortcutGuide'=@('ShortcutGuide','ShortcutGuideXAML')
    'MouseWithoutBorders'=@('MouseWithoutBorders','MouseWithoutBordersXAML')
    'AdvancedPaste'=@('AdvancedPaste','AdvancedPasteXAML')
    'NewPlus'=@('NewPlus','NewPlusXAML')
    'PowerDisplay'=@('PowerDisplay','PowerDisplayXAML')
    'LightSwitch'=@('LightSwitch','LightSwitchXAML','LightSwitchService','LightSwitchLib')
    'CmdPal'=@('CmdPal','CmdPalExtensions','Microsoft.CommandPalette.Extensions','Microsoft.CommandPalette.Extensions.Toolkit')
    'CmdNotFound'=@('CmdNotFound')
    'ZoomIt'=@('ZoomIt','ZoomItXAML')
    'Run'=@('RunPlugins','PowerLauncher','PowerLauncherXAML','WoxInfrastructure','WoxPlugin')
}

# Dateien, die NIE geloescht werden, obwohl sie zu einem (evtl. abgewaehlten) Modul passen -
# die Settings-UI laedt sie zur Laufzeit.
$FilterKeepAlways = @(
    'PowerToys.MouseJump.Common.dll',
    'PowerToys.ZoomItSettingsInterop.dll',
    'PowerDisplay.Models.dll'
)

# Diese Ausgabedateien werden auch bei ausgewaehltem Muttermodul nicht ausgeliefert.
# Die neue Advanced-Paste-CLI erhaelt keine separate Freigabe. Boost.Regex ist seit
# dem Upstream-Update header-only; alte NuGet-Runtime-Binaries duerfen nicht bleiben.
$FilterAlwaysDenyPatterns = @(
    'PowerToys.AdvancedPaste.Cli*',
    'PowerToys.CliShim*',
    'EnableModule.ps1',
    'UpgradeModule.ps1',
    'DisableModule.ps1',
    'CheckCmdNotFoundRequirements.ps1',
    'InstallWinGetClientModule.ps1',
    'InstallPowerShell7.ps1',
    'boost_regex-vc143*.dll',
    'boost_regex-vc143*.pdb',
    'PowerToys.ColorPickerUI.resources.dll',
    'PowerToys.PowerOCR.resources.dll',
    'PowerToys.WorkspacesEditor.resources.dll'
)

# ColorPicker, Textextraktor und Workspaces sind nach WinUI 3 migriert. Nur ihre alten
# Root-Artefakte entfernen; die neuen WinUI3Apps-Dateien und Modul-Interfaces bleiben.
$FilterLegacyRootPatterns = @(
    'PowerToys.ColorPickerUI.*',
    'PowerToys.PowerOCR.*',
    'PowerToys.WorkspacesEditor.*',
    'PowerToys.WorkspacesLauncherUI.*'
)
