#!/bin/bash

if (( $# == 1 )); then
        # param 1 is a number and in range [1, 100]
        if (( $1 >= 1 && $1 <= 100 )); then
                hex=$(printf "0x%02x" "$1")
                echo "Executing:"
                echo "  ipmitool raw 0x30 0x30 0x01 0x00"
                echo "  ipmitool raw 0x30 0x30 0x02 0xff $hex"
                ipmitool raw 0x30 0x30 0x01 0x00 > /dev/null
                ipmitool raw 0x30 0x30 0x02 0xff "$hex" > /dev/null
                exit 0
        fi

        # param 1 is 0
        if [[ $1 == 0 ]]; then
                echo "Executing:"
                echo "  ipmitool raw 0x30 0x30 0x01 0x01"
                ipmitool raw 0x30 0x30 0x01 0x01 > /dev/null
                exit 0
        fi
fi

echo >&2
echo "Usage: $0 <speed>" >&2
echo >&2
echo "speed:" >&2
echo "  0       enable auto mode" >&2
echo "  1-100   fan speed percentage" >&2
echo >&2

exit 1
