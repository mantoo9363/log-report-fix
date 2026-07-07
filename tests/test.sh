#!/bin/bash

pytest /tests/test_outputs.py \
  --ctrf=/app/ctrf.json \
  -rA

STATUS=$?

if [ "$STATUS" -eq 0 ]; then
    echo 1 > /app/reward.txt
else
    echo 0 > /app/reward.txt
fi

exit $STATUS