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

# --- HEADER SECTION ---
clear
echo -e "$G"
echo "  ██████╗██╗██████╗  ██████╗ ██╗  ██╗"
echo " ██╔════╝██║██╔══██╗██╔═══██╗██║ ██╔╝"
echo " ╚█████╗ ██║██████╔╝██║   ██║█████╔╝ "
echo "  ╚═══██╗██║██╔══██╗██║   ██║██╔═██╗ "
echo " ██████╔╝██║██████╔╝╚██████╔╝██║  ██╗"
echo " ╚═════╝ ╚═╝╚═════╝  ╚═════╝ ╚═╝  ╚═╝"
echo -e "         $B S T O R E   P R E M I U M$W"
echo -e "$G ──────────────────────────────────────────$W"
echo -e "$W [>] DEVICE   : $C $BRAND $MODEL$W"
echo -e "$W [>] ANDROID  : $C $ANDROID$W"
echo -e "$G ──────────────────────────────────────────$W"
echo ""

# --- LOGIN SYSTEM ---
# මෙන්න මෙතන තමයි වැදගත්ම දේ
echo -ne "$Y [?] ENTER ACCESS KEY : $W"
read input_key

# හරියටම Key එක මෙතන තියෙනවා
REAL_KEY="SIBOKxSACHI_optimize.secure@2026_V1.1"

if [[ "$input_key" == "$REAL_KEY" ]]; then
    echo -e "\n$G [+] KEY VERIFIED! ACCESS GRANTED.$W"
    echo -e "$C [!] INITIALIZING SYSTEM MAGIC...$W"
    sleep 1
    
    # Progress Bar
    echo -ne "$G [#---------] 10%\r" ; sleep 0.2
    echo -ne "$G [###-------] 30%\r" ; sleep 0.2
    echo -ne "$G [#####-----] 50%\r" ; sleep 0.2
    echo -ne "$G [#######---] 80%\r" ; sleep 0.2
    echo -ne "$G [##########] 100%\r" ; sleep 0.2
    echo -e "\n"

    # Optimization Settings
    settings put system pointer_speed 7 > /dev/null 2>&1
    setprop debug.performance.tuning 1 > /dev/null 2>&1
    setprop persist.sys.touch.pressure 1 > /dev/null 2>&1

    echo -e "$G [✓] SIBOK STORE MAGIC ACTIVATED!$W"
    echo -e "$Y [!] RESTART YOUR GAME NOW. 🐵🔥$W"
    echo -e "$G ──────────────────────────────────────────$W"
else
    echo -e "\n$R [X] INVALID ACCESS KEY!$W"
    echo -e "$W Check website: $C sibok222.github.io/sibok_store/$W"
    exit
fi
