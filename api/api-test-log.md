# API Testing Log
**Application:** Shady Meadows B&B  
**Base URL:** `https://automationintesting.online`  
**Testing type:** Browser Network API inspection  
**Date range tested:** 8–11 December 2026 and 9–11 December 2026

## 1. API Requests Observed

| No. | Method | Endpoint | Status | Purpose |
|---:|---|---|---|---|
| 1 | GET | `/ui-api/room` | 200 | Retrieve room list |
| 2 | GET | `/ui-api/branding` | 200 | Retrieve website branding |
| 3 | GET | `/ui-api/room?checkin=2026-12-08&checkout=2026-12-11` | 200 | Retrieve rooms for selected dates |
| 4 | GET | `/ui-api/room/1` | 200 | Retrieve Single Room details |
| 5 | GET | `/ui-api/report/room/1` | 200 | Retrieve Single Room availability report |
| 6 | GET | `/ui-api/room/2` | 200 | Retrieve Double Room details |
| 7 | GET | `/ui-api/report/room/2` | 200 | Retrieve Double Room availability report |
| 8 | GET | `/ui-api/room/3` | 200 | Retrieve Suite details |
| 9 | GET | `/ui-api/report/room/3` | 200 | Retrieve Suite availability report |
| 10 | GET | `/ui-api/room?checkin=2026-12-09&checkout=2026-12-11` | 200 | Retrieve rooms for updated dates |

**Note:** The same date-filtered request was triggered twice and both responses contained the same eight room records. Branding and general room-list requests were also observed again during navigation. Repeated calls are not counted as new unique endpoints.

## 2. Response Observations

### Room listing
The general room endpoint returned four rooms during the latest observation:

- Room 101 – Single – £100
- Room 102 – Double – £150
- Room 103 – Suite – £225
- Room 105 – Family – £350

### Room details
The individual room endpoints returned details matching the public room pages:

- Room 101: TV, WiFi, Safe
- Room 102: TV, Radio, Safe
- Room 103: Radio, WiFi, Safe

### Availability reports
- Room 101: Unavailable from 1–5 February 2026 and 6–7 December 2026.
- Room 102: Unavailable from 2–4 February 2026.
- Room 103: Unavailable from 1–5 March 2026.

### Date-filtered