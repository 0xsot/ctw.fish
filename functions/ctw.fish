function ctw --description 'Connect to WiFi network'
    if not command -v nmcli &> /dev/null
        echo "Error: nmcli not found" >&2
        return 1
    end

    argparse 'r/rescan' 's/saved' 'd/disconnect' 'h/help' -- $argv
    or return 1

    if set -q _flag_help
        echo "Usage: ctw [OPTIONS] [SSID]"
        echo ""
        echo "Options:"
        echo "  -r, --rescan      Rescan networks"
        echo "  -s, --saved       Show saved connections"
        echo "  -d, --disconnect  Disconnect"
        echo "  -h, --help        Show help"
        return 0
    end

    if set -q _flag_disconnect
        nmcli device disconnect (nmcli -t -f DEVICE,TYPE device | grep ':wifi$' | cut -d: -f1)
        return $status
    end

    if set -q _flag_saved
        nmcli -f NAME,TYPE connection show | grep wifi
        return 0
    end

    if set -q _flag_rescan
        nmcli device wifi rescan
        sleep 2
    end

    if test (count $argv) -eq 0
        nmcli -f SSID,SIGNAL,SECURITY,BARS device wifi list | head -n 20
        echo ""
        read -P "SSID: " ssid
        test -z "$ssid"; and return 0
        set argv $ssid
    end

    set -l ssid $argv[1]
    nmcli device wifi connect $ssid -a
end
