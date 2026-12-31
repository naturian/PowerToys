#pragma once

#include <algorithm>
#include <array>
#include <cstddef>
#include <span>
#include <string_view>

#include "module_registration.h"

// Minimal build: Runner only knows the packaged modules. Otherwise it would try to load DLLs
// that the installer does not contain. Configure-Modules.ps1 generates the list from
// selected-modules.txt. Do not edit the entries between the markers manually.
inline constexpr std::wstring_view MINIMAL_MODULE_DLLS[] = {
    // BEGIN_GENERATED_MODULES
    L"PowerToys.FancyZonesModuleInterface.dll",
    L"PowerToys.AlwaysOnTopModuleInterface.dll",
    L"PowerToys.CropAndLockModuleInterface.dll",
    L"PowerToys.PowerOCRModuleInterface.dll",
    L"PowerToys.WorkspacesModuleInterface.dll",
    L"WinUI3Apps/PowerToys.ImageResizerExt.dll",
    L"WinUI3Apps/PowerToys.FileLocksmithExt.dll",
    L"WinUI3Apps/PowerToys.PowerRenameExt.dll",
    L"WinUI3Apps/PowerToys.Peek.dll",
    L"PowerToys.ColorPicker.dll",
    L"WinUI3Apps/PowerToys.MeasureToolModuleInterface.dll",
    L"PowerToys.PowerDisplayModuleInterface.dll",
    L"PowerToys.LightSwitchModuleInterface.dll",
    L"PowerToys.CursorWrap.dll",
    L"PowerToys.FindMyMouse.dll",
    L"PowerToys.MouseHighlighter.dll",
    L"WinUI3Apps/PowerToys.MouseJump.dll",
    L"PowerToys.MousePointerCrosshairs.dll",
    L"PowerToys.AltWindowCycle.dll",
    L"PowerToys.AdvancedPasteModuleInterface.dll",
    L"WinUI3Apps/PowerToys.NewPlus.ShellExtension.dll",
    L"PowerToys.ZoomItModuleInterface.dll",
    L"PowerToys.GrabAndMoveModuleInterface.dll",
    L"WinUI3Apps/PowerToys.ShortcutGuideModuleInterface.dll",
    // END_GENERATED_MODULES
};

// The module database uses forward slashes and the upstream catalog uses backslashes.
constexpr bool is_same_module_path(std::wstring_view left, std::wstring_view right) noexcept
{
    return std::ranges::equal(left, right, [](wchar_t a, wchar_t b) {
        return (a == L'/' ? L'\\' : a) == (b == L'/' ? L'\\' : b);
    });
}

constexpr bool is_module_selected(const ModuleRegistration& registration, std::span<const std::wstring_view> selectedDlls) noexcept
{
    return std::ranges::any_of(selectedDlls, [&](std::wstring_view dll) { return is_same_module_path(registration.dllPath, dll); });
}

constexpr std::size_t count_selected_modules(std::span<const ModuleRegistration> catalog, std::span<const std::wstring_view> selectedDlls) noexcept
{
    return static_cast<std::size_t>(std::ranges::count_if(catalog, [&](const auto& registration) { return is_module_selected(registration, selectedDlls); }));
}

// Keeps the catalog order and stays a constant expression, like the catalog itself.
template<std::size_t Count>
constexpr std::array<ModuleRegistration, Count> select_modules(std::span<const ModuleRegistration> catalog, std::span<const std::wstring_view> selectedDlls) noexcept
{
    std::array<ModuleRegistration, Count> selected{};
    std::ranges::copy_if(catalog, selected.begin(), [&](const auto& registration) { return is_module_selected(registration, selectedDlls); });
    return selected;
}
