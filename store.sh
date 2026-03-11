#!/data/data/com.termux/files/usr/bin/bash

# SIBOK STORE COLORS
G='\e[1;32m'
Y='\e[1;33m'
B='\e[1;34m'
C='\e[1;36m'
W='\e[0m'

# --- LOADING ---
clear
echo -e "$C [!] Initializing SIBOK STORE Systems...$W"
sleep 1.5

# --- LOGO ---
clear
echo -e "$G"
echo "  ██████╗██╗██████╗  ██████╗ ██╗  ██╗"
echo " ██╔════╝██║██╔══██╗██╔═══██╗██║ ██╔╝"
echo " ╚█████╗ ██║██████╔╝██║   ██║█████╔╝ "
echo "  ╚═══██╗██║██╔══██╗██║   ██║██╔═██╗ "
echo " ██████╔╝██║██████╔╝╚██████╔╝██║  ██╗"
echo " ╚═════╝ ╚═╝╚═════╝  ╚═════╝ ╚═╝  ╚═╝"
echo -e "         $B P R E M I U M   S T O R E$W"
echo -e "$G ──────────────────────────────────────────$W"
echo -e "$W  ADMIN  : $C ADMIN SIBOK$W"
echo -e "$W  STATUS : $G VERIFIED ACCESS$W"
echo -e "$G ──────────────────────────────────────────$W"
echo ""

# --- LOGIN ---
echo -ne "$W [?] ENTER ACCESS KEY: "
read input_key

if [ "$input_key" == "ADMIN_SIBOK" ]; then
    echo -e "\n$G [+] Access Granted! Connecting to Engine...$W"
    sleep 1
    
    # Progress Bar
    echo -ne "$G [#---------] 10%\r" ; sleep 0.3
    echo -ne "$G [###-------] 30%\r" ; sleep 0.3
    echo -ne "$G [#####-----] 50%\r" ; sleep 0.3
    echo -ne "$G [#######---] 80%\r" ; sleep 0.3
    echo -ne "$G [##########] 100%\r" ; sleep 0.2
    echo -e "\n"

    # Optimization Settings (Silent)
    settings put system pointer_speed 7 > /dev/null 2>&1
    setprop debug.composition.type gpu > /dev/null 2>&1
    setprop persist.sys.touch.pressure 1 > /dev/null 2>&1

    echo -e "$G [✓] SIBOK STORE OPTIMIZATION ACTIVE!$W"
    echo -e "$G ──────────────────────────────────────────$W"
else
    echo -e "\n$R [X] ACCESS DENIED!$W"
    exit
fi
