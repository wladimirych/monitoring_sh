#!/bin/bash


LOG_FILE="./monitoring.log"
MONITORING_URL="https://test.com/monitoring/test/api"
PROCESS_NAME="test"

# Logs
log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

# Check availabile
check_server_availability() {
    if ! curl -s -f --connect-timeout 10 --max-time 15 "$MONITORING_URL" > /dev/null; then
        log_message "ERROR: Monitoring server is not available"
        return 1
    fi
    return 0
}

# Check lounched process
check_process() {
    if pgrep -x "$PROCESS_NAME" > /dev/null; then
        return 0 # True
    else
        return 1  # False
    fi
}

# Main 
main() {
    #  Check availabile monitor server
    if ! check_server_availability; then
        exit 1
    fi

    #  Check status process
    if check_process; then
        # Process running
        if curl -s -f --connect-timeout 10 --max-time 15 "$MONITORING_URL" > /dev/null; then
            # Request success
            echo "Process $PROCESS_NAME is running - monitoring request sent"
        else
            log_message "ERROR: Failed to send monitoring request for $PROCESS_NAME"
        fi
    else
        # Process not running (nothing to do)
        echo "Process $PROCESS_NAME is not running - no action taken"
    fi
}

# Runnning
main
