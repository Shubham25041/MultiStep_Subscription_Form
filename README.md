# Multi-step Subscription Form

A responsive, four-step subscription form with a confirmation screen. It is implemented with vanilla HTML, CSS and JavaScript; no frontend build step is required.

## Run locally

From this directory, run:

```bash
npm start
```

Then open <http://localhost:8081>.

You can also open `index.html` directly in a browser.

## Included behavior

- Personal information validation for name, email and phone, including native browser validity messages.
- Monthly/yearly plan selection and pricing.
- Optional add-ons with billing-aware prices.
- Summary calculation and a Change action to edit the plan.
- Back/next navigation while preserving all entries and selections.
- Responsive desktop and mobile layouts, keyboard focus states and accessible labels.

## Assessment note

The supplied `run_assessment.sh` expects both a deployed HTTPS URL in `submit.txt` and an `assessment/` directory containing `runCypress.js` and `process_filtered_logs.py`. Those assessment files and a deployed URL were not included with the materials supplied for this build. After deployment, create `submit.txt` in this project root with only the deployed HTTPS URL on its first line, and place the assessment directory here before running `./run_assessment.sh`.
