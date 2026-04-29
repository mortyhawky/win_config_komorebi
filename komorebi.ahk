; ------------------------------------------------
;   ~/.config/komorebi/komorebi.ahk
; ------------------------------------------------
#Requires AutoHotkey 2.0.23
#SingleInstance Force

CoordMode "ToolTip"
tipX := 15
tipY := 55
tipTime := 3000
showTip := true
sleep tipTime/3

ToolTip()
ToolTip "  ~   #A:  STARTED..:   " . A_ScriptName . "  ~  ", tipX, tipY
SetTimer () => ToolTip(), -TIPTIME

#A:: reload

; Get the environment variable $Env:XDG_CONFIG_HOME from Win11
; And display that variable in a MsgBox:

^#V::
{
  EnvVar := EnvGet("XDG_CONFIG_HOME")
  ToolTip()
  ;ToolTip "  ~   #K:  STARTED..:   " . A_ScriptName . "  ~  ", tipX, tipY
  ToolTip "  ~   " . EnvVar . "  ~  ", tipX, tipY
  SetTimer () => ToolTip(), -TIPTIME
  MsgBox "EnvVar=" . EnvVar
}
