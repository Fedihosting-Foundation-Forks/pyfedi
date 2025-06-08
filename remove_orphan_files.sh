#!/bin/bash

source venv/bin/activate
export FLASK_APP=pyfedi.py
ddtrace-run flask remove_orphan_files
