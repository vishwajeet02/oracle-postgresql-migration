
#!/bin/bash

# Restore hr_comp schema backup into verification database

pg_restore \
    -h localhost \
    -p 5432 \
    -U postgres \
    -d pg_mig_restore_check \
    --no-owner \
    --no-privileges \
    C:/tmp/hr_comp.dump
