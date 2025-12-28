#Requires AutoHotkey v2.0
#SingleInstance Force

; --- Configuration ---
Sensitivity := 5      ; Increased slightly to avoid "shaking"
CheckInterval := 20   ; Checking 50 times per second
TapDuration := 60     ; Increased to 60ms (approx 4 frames at 60fps)

; --- Variables ---
LastX := 0
LastY := 0
ToggledOn := false    

; The Toggle: Shift (+) and Q
+q:: {
    global ToggledOn := !ToggledOn
    if (ToggledOn)
        SoundBeep(750, 200) 
    else
        SoundBeep(300, 200) 
}

SetTimer(WatchMouse, CheckInterval)

WatchMouse() {
    global LastX, LastY
    
    if (ToggledOn and WinActive("ahk_exe eldenring.exe")) {
        ; Detect if you are holding movement keys physically
        IsMoving := GetKeyState("a", "P") or GetKeyState("s", "P") or GetKeyState("d", "P") or GetKeyState("w", "P")
        
        if (!IsMoving) {
            MouseGetPos(&CurrentX, &CurrentY)
            
            DiffX := Abs(CurrentX - LastX)
            DiffY := Abs(CurrentY - LastY)
            
            if (DiffX > Sensitivity or DiffY > Sensitivity) {
                ; SendEvent is more reliable for games than standard Send
                SendEvent("{w down}")
                Sleep(TapDuration)
                SendEvent("{w up}")
            }
            
            LastX := CurrentX
            LastY := CurrentY
        }
    }
}

F10::ExitApp()