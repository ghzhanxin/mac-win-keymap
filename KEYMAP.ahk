; https://www.autohotkey.com/docs/v2/
;#	Win, Hotkeys that include Win (e.g. #a) will wait for Win to be released before sending any text containing an L keystroke. 
;!	Alt
;^	Ctrl
;+	Shift
;&	An ampersand may be used between any two keys or mouse buttons to combine them into a custom hotkey.
;~  When the hotkey fires, its key's native function will not be blocked (hidden from the system).
;$  This is usually only necessary if the script uses the Send function to send the keys that comprise the hotkey itself, which might otherwise cause it to trigger itself.

#Requires AutoHotkey v2.0

QuickOpen(title, address, revert := "no") {
    if (WinExist(title)) {
        if (WinActive(title)) {
            if (revert == "yes") {
                WinMinimize(title)
            }
        } else {
            WinActivate(title)
        }
    } else {
        Run address
    }
}

; open application conveniently
$#1:: QuickOpen("ahk_exe Notion.exe", "C:\Users\zhanxin\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Notion.lnk", "yes")
$#2:: QuickOpen("ahk_exe chrome.exe", "C:\ProgramData\Microsoft\Windows\Start Menu\Programs\Google Chrome.lnk")
$#3:: QuickOpen("ahk_exe Code.exe", "C:\Users\zhanxin\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Visual Studio Code\Visual Studio Code.lnk")
$#4:: QuickOpen("ahk_exe WindowsTerminal.exe", "C:\Users\zhanxin\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Terminal.lnk", "yes")
$#5:: QuickOpen("ahk_exe QQMusic.exe", "C:\ProgramData\Microsoft\Windows\Start Menu\Programs\腾讯软件\QQ音乐\QQ音乐.lnk", "yes")

; change window in application
GroupAdd "chrome_group", "ahk_exe chrome.exe"
GroupAdd "edge_group", "ahk_exe msedge.exe"
GroupAdd "vsc_group", "ahk_exe Code.exe"
#`:: {
    if (WinActive("ahk_exe chrome.exe")) {
        GroupActivate("chrome_group")
    }
    if (WinActive("ahk_exe msedge.exe")) {
        GroupActivate("edge_group")
    }
    if (WinActive("ahk_exe code.exe")) {
        GroupActivate("vsc_group")
    }
}



; Mac Win Remapping
#a:: Send "^a"
#b:: Send "^b"
#c:: Send "^c"
#d:: Send "^d"
; #e:: Send "^e"
#f:: Send "^f"
#g:: Send "^g"
#h:: Send "^h"
; #i:: Send "^i"
#j:: Send "^j"
; #k:: Send "^k"
$#l:: Send "^l"
; #m:: Send "^m"
#n:: Send "^n"
#o:: Send "^o"
#p:: Send "^p"
#q:: Send "!{F4}"
; #r:: Send "^r"
#s:: Send "^s"
#t:: Send "^t"
#u:: Send "^u"
#v:: Send "^v"
#w:: Send "^w"
#x:: Send "^x"
; #y:: Send "^y"
#z:: Send "^z"

#+a:: Send "^+a"
#+b:: Send "^+b"
#+c:: Send "^+c"
#+d:: Send "^+d"
#+e:: Send "^+e"
$#+f:: Send "^+f"
#+g:: Send "^+g"
#+h:: Send "^+h"
#+i:: Send "^+i"
#+j:: Send "^+j"
#+k:: Send "^+k"
#+l:: Send "^+l"
#+m:: Send "^+m"
#+n:: Send "^+n"
#+o:: Send "^+o"
#+p:: Send "^+p"
#+q:: Send "^+q"
#+r:: Send "^+r"
#+s:: Send "^+s"
#+t:: Send "^+t"
#+v:: Send "^+v"
#+u:: Send "^+u"
#+w:: Send "^+w"
#+x:: Send "^+x"
#+y:: Send "^+y"
#+z:: Send "^y"
!#f:: Send "^h"

#,:: Send "^,"
#/:: Send "^/"
#\:: Send "^\"
$#Tab:: Send "!{Tab}"
$!Tab:: Send "#{Tab}"
$#Space:: Send "!{Space}"

; VS Code Remapping
; Insert line below/above
#Enter:: Send "^{Enter}"
#+Enter:: Send "^+{Enter}"

; Go to beginning/end of file
#Up:: Send "^{Home}"
#Down:: Send "^{End}"
; Insert cursor above/below
#!Up:: Send "^!{Up}"
#!Down:: Send "^!{Down}"

; Emacs Remapping https://jblevins.org/log/kbd
; Moving the cursor, char word line
$^f:: Send "{Right}"
$^b:: Send "{Left}"
$^a:: Send "{Home}"
$^e:: Send "{End}"
$^p:: Send "{Up}"
$^n:: Send "{Down}"

; Deleting text
^d:: Send "{Delete}"
^h:: Send "{BackSpace}"
!Backspace:: Send "^{Backspace}"
^k:: {
    Send "+{End}"
    Send "{Delete}"
}
#Backspace:: {
    Send "+{Home}"
    Send "{Delete}"
}

; ==============================================
; 禁用 Win 键自带弹窗（避免干扰）
; ==============================================
~LWin::return
~RWin::return