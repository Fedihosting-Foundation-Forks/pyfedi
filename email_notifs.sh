#!/bin/bash

source venv/bin/activate > /dev/null 2>&1
export FLASK_APP=pyfedi.py
ddtrace-run flask send_missed_notifs
ddtrace-run flask process_email_bounces
ddtrace-run flask clean_up_old_activities
