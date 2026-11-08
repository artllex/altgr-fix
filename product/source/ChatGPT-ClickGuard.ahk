;@Ahk2Exe-SetName ALTGR FIX
;@Ahk2Exe-SetDescription Blocks AltGr plus left click in ChatGPT
;@Ahk2Exe-SetVersion 0.2.0
#Requires AutoHotkey v2.0
#SingleInstance Force

if A_Args.Length && A_Args[1] = "--stop"
    ExitApp()

InstallKeybdHook()
KeyHistory(0)
A_IconTip := "ALTGR FIX — ochrona przed AltGr + klik w ChatGPT"
A_TrayMenu.Delete()
A_TrayMenu.Add("Ochrona aktywna", ToggleProtection)
A_TrayMenu.Check("Ochrona aktywna")
A_TrayMenu.Add()
A_TrayMenu.Add("Zakończ ALTGR FIX", (*) => ExitApp())

; Replace only the earlier guard created for this project; leave dash.ahk alone.
if A_IsCompiled {
    legacy := A_Startup "\ChatGPT-ClickGuard.ahk"
    DetectHiddenWindows(true)
    for hwnd in WinGetList("ahk_class AutoHotkey") {
        try {
            if InStr(WinGetTitle("ahk_id " hwnd), legacy " - AutoHotkey") = 1
                PostMessage(0x10, 0, 0, , "ahk_id " hwnd)
        }
    }
    DetectHiddenWindows(false)
    if FileExist(legacy) {
        try {
            if InStr(FileRead(legacy), "ShouldBlockChatGPTClick")
                FileMove(legacy, legacy ".disabled-by-altgr-fix", true)
        }
    }
}

ToggleProtection(*) {
    Suspend(-1)
    if A_IsSuspended {
        A_TrayMenu.Uncheck("Ochrona aktywna")
        A_IconTip := "ALTGR FIX — ochrona wstrzymana"
    } else {
        A_TrayMenu.Check("Ochrona aktywna")
        A_IconTip := "ALTGR FIX — ochrona przed AltGr + klik w ChatGPT"
    }
}

ShouldBlockChatGPTClick() {
    ; Check physical right Alt only. Ordinary left/right Ctrl clicks pass through.
    if !GetKeyState("RAlt", "P")
        return false
    MouseGetPos(, , &targetWindow)
    if !targetWindow
        return false
    try {
        return WinGetProcessName("ahk_id " targetWindow) = "ChatGPT.exe"
    } catch {
        return false
    }
}

#HotIf ShouldBlockChatGPTClick()
*LButton::Return
#HotIf