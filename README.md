### A Basic Auto-Rotation Feature for Elden Ring

I play Elden Ring on mouse and keyboard and found the controls pretty terrible. Adding a feature to turn my character following my camera (similar to monster hunter wilds) greatly enhances my experience, so I did just that.

#### Method 1: Cheat Engine

Building off of the hexington cheat table, I wrote the script BasicFocusModeV2.lua, which reads the camera yaw symbol ("Yaw") exposed by hexington, calculates the character rotation and stores it in the memory address also exposed by hexington ("Cos(Azimuth/2)" and "Sin(Azimuth/2)").

#### Rotation Calculation Process:

Camera Yaw Input: The script reads the current camera yaw angle from memory

Angle Inversion: The camera yaw is inverted by multiplying by -1 to convert from camera direction to character facing direction

Half-Angle Conversion: The inverted angle is divided by 2 to get the half-angle

Trigonometric Components: The half-angle is used to calculate:

Cos(Azimuth/2) = cosine of the half-angle

Sin(Azimuth/2) = sine of the half-angle

This script was tested on Elden Ring 1.16.1 and version 5.0 of the hexington script.

To add this script yourself to the hexington cheat table, simply download the original table and open it in Cheat Engine, then 'Memory View' -> 'Tools' -> 'Auto Assemble', and paste the contents of BasicFocusModeV2.lua inside. Then, 'File' -> 'Assign to current cheat table'. Then you just need to '[Enable]' the main script, and enable this script.

#### Method 2: Autohotkey

This is just a basic ahk script that taps 'W' whenever it detects mouse movements. Pretty basic. Shift + Q to toggle it on or off.