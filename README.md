# QA Engineer Assessment – Shady Meadows B&B

## Project Overview

This repository contains QA assessment work for the Shady Meadows B&B booking application.

Application: https://automationintesting.online

The assessment covers manual testing, test case design, exploratory testing, API observations, database verification planning, bug reporting, and test strategy.

## Project Structure

```text
qa-engineer-assessment/
├── report/
│   ├── test-strategy.md
│   └── bug-reports.md
├── test-cases/
│   └── test-cases.csv
├── api/
│   └── api-test-log.md
├── sql/
│   └── booking-verification.sql
├── evidence/
└── automation/
```

## Testing Scope

- Homepage and room availability
- Room details and pricing
- Guest booking workflow
- Booking form validation
- Booking confirmation
- Admin login and dashboard
- Room inventory
- Booking reports
- Branding and messages
- Browser-observed API requests
- Database verification planning

## Tools Used

- Google Chrome
- Chrome Developer Tools – Network
- Visual Studio Code
- PostgreSQL query scripts
- CSV test case documentation
- Markdown documentation

## Key Deliverables

| Deliverable | Location |
|---|---|
| Test strategy | `report/test-strategy.md` |
| Bug and observation report | `report/bug-reports.md` |
| Test cases | `test-cases/test-cases.csv` |
| API test log | `api/api-test-log.md` |
| SQL verification script | `sql/booking-verification.sql` |

## Execution Status and Limitations

- Manual exploration was performed on the public demo application.
- Browser API requests were observed and documented.
- The documented test cases are not all executed.
- API chaining and the full 15-request API test requirement remain incomplete.
- PostgreSQL database access was not established; SQL queries are provided as schema-inspection and verification templates.
- Observations are distinguished from confirmed defects.
- Automated test execution and supporting evidence should be added when available.

## Conclusion

This repository documents the testing approach, observed application behaviour, test scenarios, and proposed verification activities for the Shady Meadows B&B application. Outstanding assessment requirements are identified transparently rather than represented as completed.