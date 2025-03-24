# TMUX widgets.sh file

# This script takes a bunch of widgets as command line
# arguments and outputs them as a formatted string.


# Widgets
battery() {
    output=""
    if [[ $(acpi -b | awk 'NR==1{print $3}') = 'Charging,' ]]; then
        output+="󰂄 "
    else
        output+="󰁹 "
    fi
    output+=$(acpi -b | awk 'NR==1{print $4}')
    echo "${output:0:-1}"
}

mem() {
    icon=" "
    output=$(free | grep 'Mem:' | awk '{print ($3 / $2) * 100}')
    echo "$icon${output:0:-2}%"
}

cpu() {
    icon=" "
    output=$(top -bn1 | grep 'Cpu(s)' | awk '{print $2 + $4 + $6 + $10 + $12 + $14 + $16 }')
    echo "$icon$output%"
}

# Driver Code

if [[ $# -eq 0 ]]; then
    echo "Usage: $0 <widget1> <widget2>... <widgetN>"
    exit 1
fi

$1
