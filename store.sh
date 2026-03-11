#!/data/data/com.termux/files/usr/bin/bash

# --- COLORS ---
G='\e[1;32m'
Y='\e[1;33m'
B='\e[1;34m'
C='\e[1;36m'
R='\e[1;31m'
W='\e[0m'

# --- GET DEVICE INFO ---
MODEL=$(getprop ro.product.model)
BRAND=$(getprop ro.product.brand)
ANDROID=$(getprop ro.build.version.release)
MANU=$(getprop ro.product.manufacturer)

clear
echo -e "$G [!] Connecting to SIBOK Secure Server..."
sleep 1.5

# --- HEADER LOGO ---
clear
echo -e "$G"
echo "  ██████╗██╗██████╗  ██████╗ ██╗  ██╗"
echo " ██╔════╝██║██╔══██╗██╔═══██╗██║ ██╔╝"
echo " ╚█████╗ ██║██████╔╝██║   ██║█████╔╝ "
echo "  ╚═══██╗██║██╔══██╗██║   ██║██╔═██╗ "
echo " ██████╔╝██║██████╔╝╚██████╔╝██║  ██╗"
echo " ╚═════╝ ╚═╝╚═════╝  ╚═════╝ ╚═╝  ╚═╝"
echo -e "         $B S T O R E   S E C U R E$W"
echo -e "$G ──────────────────────────────────────────$W"

# --- DISPLAY USER INFO ---
echo -e "$W [>] USER DEVICE   : $C $BRAND $MODEL$W"
echo -e "$W [>] MANUFACTURER  : $C $MANU$W"
echo -e "$W [>] ANDROID VER   : $C $ANDROID$W"
echo -e "$W [>] STATUS        : $R UNAUTHORIZED$W"
echo -e "$G ──────────────────────────────────────────$W"
echo ""

# --- LOGIN SYSTEM ---
echo -e "$Y [!] PLEASE ENTER YOUR ENCRYPTED KEY$W"
echo -ne "$W [?] KEY: "
read input_key

# NEW SECURE KEY
SECURE_KEY="SIBOKxSACHI_optimize.secure@2026_V1.1"

if [ "$input_key" == "$SECURE_KEY" ]; then
    echo -e "\n$G [+] ACCESS GRANTED! USER VERIFIED.$W"
    echo -e "$C [!] INITIALIZING MASTER OPTIMIZATION...$W"
    
    # Progress bar
    echo -ne "$G [#---------] 10%\r" ; sleep 0.4
    echo -ne "$G [###-------] 30%\r" ; sleep 0.3
    echo -ne "$G [#####-----] 50%\r" ; sleep 0.5
    echo -ne "$G [#######---] 80%\r" ; sleep 0.3
    echo -ne "$G [##########] 100%\r" ; sleep 0.2
    echo -e "\n"

    # Optimization Settings
    settings put system pointer_speed 7 > /dev/null 2>&1
    setprop debug.composition.type gpu > /dev/null 2>&1
    setprop persist.sys.touch.pressure 1 > /dev/null 2>&1

    echo -e "$G [✓] SIBOK ENGINE IS NOW ACTIVE!$W"
    echo -e "$Y [!] ENJOY YOUR PREMIUM EXPERIENCE.$W"
    echo -e "$G ──────────────────────────────────────────$W"
else
    echo -e "\n$R [X] ACCESS DENIED! INVALID KEY.$W"
    echo -e "$W Check the SIBOK STORE Website for the new key.$W"
    exit
fi
