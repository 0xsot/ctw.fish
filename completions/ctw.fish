complete -c ctw -s r -l rescan -d "Rescan networks"
complete -c ctw -s s -l saved -d "Show saved connections"
complete -c ctw -s d -l disconnect -d "Disconnect"
complete -c ctw -s h -l help -d "Show help"

complete -c ctw -f -a "(nmcli -t -f SSID device wifi list 2>/dev/null | string trim)"
