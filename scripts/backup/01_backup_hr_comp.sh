#!/bin/bash

# Backup the hr_comp schema from pg_mig_capstone

pg_dump \
    -h localhost \
    -p 5432 \
    -U postgres \
    -d pg_mig_capstone \
    -n hr_comp \
    -Fc \
    -f C:/tmp/hr_comp.dump
