#!/bin/bash
echo  "Network Check Started"
pingcheck() {
ping -c 1 -W 1 www.google.com > /dev/null 2>&1
if [ $? -eq 0 ]; then
echo "You are Already Connected to Internet"
else
echo "You are Not Connected to Internet"
fi
}
firewallcheck() {
echo "-----------------------------------------------------------------------"
echo "Checking Firewall Status"
echo "-----------------------------------------------------------------------"
sudo ufw status
echo "-----------------------------------------------------------------------"
echo "1. If you want to Skip Just Press the Enter Button in Keyboard"
read -p "2. If inactive Enable by entering the following Command: sudo ufw enable >>> " fire
$fire
echo "-----------------------------------------------------------------------"
}
socketstatcheck() {
ss -tulnape
echo "-----------------------------------------------------------------------"
echo "1. If you want to Skip just press the Enter Button in Keyboard"
echo "2. Are you want to check specific Process use command: ps <PID> >>> "
echo "3. Are you want to Kil any Suspicious Process use command: sudo kill <PID> >>> "
read cmd
if [ -z "$cmd" ]; then
echo "-----------------------------------------------------------------------"
echo "You have Skipped"
else
echo "Your Command is Running"
fi
$cmd
}
sudo ip addr
echo "-----------------------------------------------------------------------"
read -p "Enter your IP Address here: " ipadd
echo "-----------------------------------------------------------------------"
if [ -z "$ipadd" ]; then
echo "You Have Skipped"
exit 1
fi
if [[ ! "$ipadd" =~ ^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$ ]]; then
echo "Error: '$ipadd' is not a valid IPv4 address format."
exit 1
fi
if ip addr show | grep -q "$ipadd" ; then
echo "Success: The entered IP Address $ipadd matches a local interface."
else
echo "Failure: The entered IP Address $ipadd does not match any local interfaces."
exit 1
fi
echo "Your IP Address is: $ipadd"
pingcheck
firewallcheck
echo "Sockect Statistics Command is Running"
echo "-----------------------------------------------------------------------"
socketstatcheck


