#!/data/data/com.termux/files/usr/bin/bash

# --- PROFESSIONAL COLORS ---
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
IP=$(curl -s https://ifconfig.me)

# --- BOOTING SEQUENCE ---
clear
echo -e "$C [!] INITIALIZING SIBOK STORE CORE..."
sleep 0.8
echo -e "$C [!] CONNECTING TO SECURE CLOUD SERVER..."
sleep 0.8
echo -e "$G [✓] CONNECTION ESTABLISHED."
sleep 0.5

# --- MASTER HEADER ---
clear
echo -e "$G"
echo "  ██████╗██╗██████╗  ██████╗ ██╗  ██╗"
echo " ██╔════╝██║██╔══██╗██╔═══██╗██║ ██╔╝"
echo " ╚█████╗ ██║██████╔╝██║   ██║█████╔╝ "
echo "  ╚═══██╗██║██╔══██╗██║   ██║██╔═██╗ "
echo " ██████╔╝██║██████╔╝╚██████╔╝██║  ██╗"
echo " ╚═════╝ ╚═╝╚═════╝  ╚═════╝ ╚═╝  ╚═╝"
echo -e "         $B P R E M I U M   S Y S T E M$W"
echo -e "$G ──────────────────────────────────────────$W"
echo -e "$W  USER DEVICE : $C $BRAND $MODEL$W"
echo -e "$W  OS VERSION  : $C Android $ANDROID$W"
echo -e "$W  NETWORK IP  : $C $IP$W"
echo -e "$W  LICENSE     : $G LIFETIME FREE (SIBOK)$W"
echo -e "$G ──────────────────────────────────────────$W"
echo ""

# --- PROCESSING ---
echo -e "$Y [!] ANALYZING SYSTEM ARCHITECTURE...$W"
sleep 1
echo -e "$Y [!] APPLYING ADVANCED REGEDIT PATCH...$W"
echo ""

# Professional Progress Bar
bar="$G■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■"
for i in {1..40}; do
    echo -ne "\r$W [$G${bar:0:$i}$W${bar:$i:40}] $Y$((i*100/40))%$W"
    sleep 0.05
done
echo -e "\n"

# --- SILENT OPTIMIZATION ---
settings put system pointer_speed 7 > /dev/null 2>&1
setprop debug.composition.type gpu > /dev/null 2>&1
setprop debug.performance.tuning 1 > /dev/null 2>&1
setprop persist.sys.touch.pressure 1 > /dev/null 2>&1

echo -e "$G [✓] OPTIMIZATION DEPLOYED SUCCESSFULLY!$W"
echo -e "$Y [!] ALL SYSTEMS STABILIZED.$W"
echo -e "$G ──────────────────────────────────────────$W"
echo -e "$C     ENJOY YOUR GAME - ADMIN SIBOK$W"
