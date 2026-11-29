#!/bin/sh
# Run the provided remote Cypress assessment against the deployed application.
set -e

if [ ! -f submit.txt ]; then
  echo "submit.txt is missing. Add the deployed HTTPS project URL as its only line."
  exit 1
fi

USER_LINK_SUBMISSION=$(grep -m 1 '^https://' submit.txt || true)
if [ -z "$USER_LINK_SUBMISSION" ]; then
  echo "No HTTPS URL found in submit.txt"
  exit 1
fi

if [ ! -d assessment ]; then
  echo "assessment/ directory is missing. The assessment files were not included in the supplied materials."
  exit 1
fi

cd assessment
rm -rf node_modules
echo "USER_LINK_SUBMISSION=$USER_LINK_SUBMISSION" > .env
npm install
node runCypress.js
python3 process_filtered_logs.py cypressResults.json

if [ -f "assesment_result.json" ]; then
  cp assesment_result.json ..
  echo "Assessment results generated"
else
  echo "Python script failed: assesment_result.json was not generated."
  exit 1
fi
