; StratIQ installer: colours, and one-click install

; ── Colours (dark theme) ──
; Background and text of the header bar and any page that is shown
!ifdef MUI_BGCOLOR
  !undef MUI_BGCOLOR
!endif
!define MUI_BGCOLOR "0B0C0D"
!ifdef MUI_TEXTCOLOR
  !undef MUI_TEXTCOLOR
!endif
!define MUI_TEXTCOLOR "EBE8E1"
; The list of files being installed: light text on dark
!ifdef MUI_INSTFILESPAGE_COLORS
  !undef MUI_INSTFILESPAGE_COLORS
!endif
!define MUI_INSTFILESPAGE_COLORS "EBE8E1 0B0C0D"

; ── One-click install ──
; Double-clicking the installer goes straight to the progress bar and then opens the app:
; no Welcome, folder or Finish pages. It does this by switching on the installer's own
; "passive" mode (the mode Tauri uses for updates), so shortcuts, installing over an older
; copy and uninstalling all behave exactly as Tauri built them.
Var StratIQOneClick

; Tauri inserts this macro just before the Finish page is declared, which is before the
; installer's start-up function is generated, so the start-up function can be given a hook here.
!macro NSIS_HOOK_PREFINISHPAGE
  !define MUI_CUSTOMFUNCTION_GUIINIT StratIQOneClickInit
  Function StratIQOneClickInit
    ; leave it alone when it was started with /P or /UPDATE (an updater doing its own thing)
    ${If} $PassiveMode <> 1
    ${AndIf} $UpdateMode <> 1
      StrCpy $PassiveMode 1
      StrCpy $StratIQOneClick 1
    ${EndIf}
  FunctionEnd
!macroend

; After the files are in place: open the app, but only for a double-click install.
!macro NSIS_HOOK_POSTINSTALL
  ${If} $StratIQOneClick = 1
    nsis_tauri_utils::RunAsUser "$INSTDIR\${MAINBINARYNAME}.exe" ""
  ${EndIf}
!macroend
