#!/bin/bash

source venv/bin/activate > /dev/null 2>&1
export FLASK_APP=pyfedi.py
ddtrace-run flask daily-maintenance
