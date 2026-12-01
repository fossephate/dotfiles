#!/bin/bash

source "$CONFIG_DIR/utils/aerospace.sh"

# Read live state on every event and routine update, including open/close events.
sync_aerospace_workspaces
