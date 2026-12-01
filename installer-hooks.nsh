; StratIQ installer colors (dark theme)
; Background and text of the welcome / finish pages and the header bar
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
