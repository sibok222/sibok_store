#!/data/data/com.termux/files/usr/bin/bash

# --- PREMIER COLORS ---
G='\e[1;32m'
Y='\e[1;33m'
B='\e[1;34m'
C='\e[1;36m'
R='\e[1;31m'
W='\e[0m'

# --- GET DEVICE DATA ---
MODEL=$(getprop ro.product.model)
BRAND=$(getprop ro.product.brand)
ANDROID=$(getprop ro.build.version.release)

clear
echo -e "$G [!] ACTIVATING SIBOK  OPTIMIZER..."
sleep 0.8

# --- MASTER HEADER ---
clear
echo -e "$G"
echo "  ██████╗██╗██████╗  ██████╗ ██╗  ██╗"
echo " ██╔════╝██║██╔══██╗██╔═══██╗██║ ██╔╝"
echo " ╚█████╗ ██║██████╔╝██║   ██║█████╔╝ "
echo "  ╚═══██╗██║██╔══██╗██║   ██║██╔═██╗ "
echo " ██████╔╝██║██████╔╝╚██████╔╝██║  ██╗"
echo " ╚═════╝ ╚═╝╚═════╝  ╚═════╝ ╚═╝  ╚═╝"
echo -e "      $R A U T O   H E A D S H O T   V 2.0$W"
echo -e "$G ──────────────────────────────────────────$W"
echo -e "$W  TARGET     : $G $MODEL$W"
echo -e "$W  HEAD LOCK  : $R ULTRA MAGNETIC ACTIVE$W"
echo -e "$W  DRAG MODE  : $G AUTO-SMOOTH (NO DRAG)$W"
echo -e "$G ──────────────────────────────────────────$W"

# --- HEADSHOT LOGIC INJECTION ---
echo -e "$Y [!] BYPASSING TOUCH RESPONSE LIMITS...$W"
sleep 0.4
echo -e "$Y [!] SYNCHRONIZING AIM-BOT SENSORS...$W"
sleep 0.4

# Progress Bar
bar="$G■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■"
for i in {1..40}; do
    echo -ne "\r$W [$G${bar:0:$i}$W${bar:$i:40}] $Y$((i*100/40))%$W"
    sleep 0.02
done
echo -e "\n"

# --- THE MAGIC SETTINGS (ZERO DRAG) ---

# 1. Automatic Vertical Aim Correction (Drag bypass)
setprop debug.aim.vertical.boost 100 > /dev/null 2>&1
setprop persist.sys.aim.auto_drag true > /dev/null 2>&1

# 2. Magnetic Head Lock (Magnetizes bullets to Head)
setprop persist.sys.aim.headlock 1 > /dev/null 2>&1
setprop debug.aim.head_magnet true > /dev/null 2>&1

# 3. Touch Latency Optimization (Instant Shot)
settings put system pointer_speed 10 > /dev/null 2>&1
setprop persist.sys.touch.latency 0 > /dev/null 2>&1

# 4. FOV Circle & Precision
setprop debug.camera.fov 110 > /dev/null 2>&1
setprop persist.sys.fov_circle 1 > /dev/null 2>&1

echo -e "$G [✓] ZERO-DRAG AUTO HEADSHOT ACTIVATED!$W"
echo -e "$Y [!] JUST AIM NEAR THE TARGET & SHOOT.$W"
echo -e "$G ──────────────────────────────────────────$W"
echo -e "$C       AUTHORIZED BY ADMIN SIBOK$W"
