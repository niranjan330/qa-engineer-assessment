# Bug and Observation Report – Shady Meadows B&B

## Testing Environment

- Application: https://automationintesting.online
- Browser: Google Chrome
- Testing type: Manual exploratory and functional testing
- Test dates: December 2026 booking dates were used
- Environment: Public demo application

## Important Note

The following items were observed during exploratory testing. Items marked as **Potential** require further investigation before being submitted as confirmed defects. Shared demo data may change because other users can access the environment.

---

## OBS-001: Booking validation messages do not identify fields

**Module:** Booking  
**Severity:** Medium (provisional)  
**Status:** Potential UX defect

**Steps to reproduce:**
1. Open an available room.
2. Click Reserve.
3. Submit the guest form without entering details.
4. Observe the validation messages.

**Actual observation:**

The page displayed multiple bullet-point validation messages, including:
- Size must be between 11 and 21.
- Must not be empty.
- Size must be between 3 and 30.
- Firstname should not be blank.
- Lastname should not be blank.
- Size must be between 3 and 18.

The messages did not clearly identify the corresponding input fields.

**Expected behaviour:**

Each validation message should clearly identify the field and explain the required input.

**Recommendation:**

Display field-specific validation messages beside the relevant inputs.

---

## OBS-002: Booking confirmation page has limited booking information

**Module:** Booking confirmation  
**Severity:** Medium (provisional)  
**Status:** Potential usability improvement

**Steps to reproduce:**
1. Select a room and dates.
2. Enter valid guest details.
3. Complete the booking.
4. Inspect the confirmation page.

**Actual observation:**

The confirmation page displayed:
- Booking Confirmed
- Confirmation dates
- Return home button

It did not visibly display a booking reference, guest name, room type, or total amount.

**Expected behaviour:**

The confirmation page should provide sufficient booking details for the customer to verify the reservation.

**Recommendation:**

Display a booking reference, room information, guest name, dates, and total price.

---

## OBS-003: Admin login gives a generic error for blank credentials

**Module:** Admin login  
**Severity:** Low (provisional)  
**Status:** Observed behaviour; usability improvement

**Steps to reproduce:**
1. Open the Admin panel.
2. Leave username and password blank.
3. Click Login.

**Actual observation:**

The page displayed "Invalid credentials".

**Expected behaviour:**

The application should clearly identify missing required fields, where appropriate.

**Recommendation:**

Provide field-level validation for missing username and password.

---

## OBS-004: Admin room inventory changed between visits

**Module:** Admin room inventory / API  
**Severity:** Not assigned  
**Status:** Observation – requires investigation

**Actual observation:**

The room inventory returned by the room API changed during repeated visits. For example, an additional Family room appeared in one response, while a different Family room record appeared later.

**Expected behaviour:**

Room inventory should reflect the current saved application data consistently.

**Recommendation:**

Repeat the test in a controlled environment and compare API responses with the admin inventory before reporting a defect. Shared demo data may have been modified by other users.

---

## OBS-005: Admin report data changed between visits

**Module:** Admin report  
**Severity:** Not assigned  
**Status:** Observation – requires investigation

**Actual observation:**

Booking names visible in the report were no longer visible after a refresh and subsequent login.

**Expected behaviour:**

Saved booking report information should remain consistent unless the underlying data has changed.

**Recommendation:**

Repeat the test using a controlled booking and verify the corresponding API/database record before raising a defect.

---

## OBS-006: Messages count changed between visits

**Module:** Admin messages  
**Severity:** Not assigned  
**Status:** Observation – not confirmed as defect

**Actual observation:**

The Messages count changed during different visits. Messages that appeared bold became normal after opening and closing them.

**Expected behaviour:**

Unread message counts and read status should remain consistent with the actual message states.

**Recommendation:**

Verify the unread count against the message list and repeat the test with controlled data.

---

## Summary

| ID | Finding | Status |
|---|---|---|
| OBS-001 | Validation messages do not identify fields | Potential UX defect |
| OBS-002 | Confirmation page has limited information | Potential usability improvement |
| OBS-003 | Generic message for blank admin login | Observed usability improvement |
| OBS-004 | Room inventory changed between visits | Requires investigation |
| OBS-005 | Report data changed between visits | Requires investigation |
| OBS-006 | Messages count changed between visits | Requires investigation |

|
Assessment limitation: Six observations are documented. They are not eight confirmed defects. Additional reproducible testing is required before submitting eight real bug reports.