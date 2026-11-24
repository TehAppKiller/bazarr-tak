#!/bin/bash -e

# Define config file
config_file="$SNAP_DATA/config/config.yaml"

# Check if config file exists
if [ ! -f $config_file ]; then
    echo "! Configuration file does not exist !"
else
    # Recover used port
	port=$(sed -n '/general:/,/^[^ ]/ { /^  port:/ s/^  port:[[:space:]]*//p; }' "$config_file")
	# Launch url
	xdg-open http://localhost:$port
fi
