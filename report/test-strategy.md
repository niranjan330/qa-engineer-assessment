# Test Strategy – Shady Meadows B&B

## 1. Objective

The objective of this test strategy is to evaluate the quality, reliability, usability, and functionality of the Shady Meadows B&B booking application.

Testing covers the public website, room availability, booking workflow, administration features, APIs, and database consistency.

## 2. Scope of Testing

### In Scope
- Homepage and room listing
- Check-in and check-out date selection
- Room details, pricing, and availability
- Guest information and booking confirmation
- Contact form validation
- Admin login and logout
- Admin room inventory
- Booking reports and calendar
- Branding and message management
- API responses and status codes
- Database booking and room data consistency
- Negative and boundary testing

### Out of Scope
- Production payment processing, if not available in the demo
- Third-party systems that cannot be accessed
- Security penetration testing beyond authorized assessment checks
- Load testing at production scale

## 3. Key User Workflows

1. A visitor opens the homepage and checks room availability.
2. The visitor selects a room and reviews its details and pricing.
3. The visitor enters guest details and completes a reservation.
4. The application displays a booking confirmation.
5. An administrator logs in and manages room information.
6. An administrator reviews booking reports and customer messages.

## 4. Top Business Risks

| Risk | Impact | Priority |
|---|---|---|
| Incorrect room availability | Double booking or lost reservations | Critical |
| Incorrect price calculation | Revenue loss and customer complaints | High |
| Booking data not saved correctly | Lost reservations | Critical |
| Invalid guest data accepted | Incorrect customer records | High |
| Admin access control failure | Unauthorized data changes | Critical |
| API and UI data mismatch | Incorrect information displayed | High |
| Booking confirmation missing details | Customer confusion | Medium |

## 5. Test Approach

### Functional Testing
Validate all major user workflows, including searching for rooms, viewing details, completing reservations, and using admin features.

### UI and Usability Testing
Check page navigation, labels, buttons, validation messages, layout consistency, and confirmation information.

### Negative Testing
Test blank fields, invalid email addresses, invalid phone numbers, invalid credentials, and unsupported date selections.

### API Testing
Validate HTTP status codes, response structures, required fields, error handling, and consistency between API responses and website information.

### Database Testing
Use PostgreSQL queries to verify booking records, room references, dates, prices, and possible duplicate or inconsistent records. Database verification must use the actual schema provided by the application.

### Integration Testing
Verify that room availability, booking submission, API responses, and booking records remain consistent across the application.

## 6. Test Pyramid

- **Unit tests:** Validate individual business rules, such as price calculation and input validation.
- **API tests:** Validate endpoints, response data, authentication, and integration between services.
- **UI tests:** Validate critical end-to-end user journeys through the browser.

The majority of automated tests should be at unit and API levels because they are faster and easier to maintain. UI automation should focus on critical customer journeys.

## 7. Recommended Smoke Test Suite

Run these checks after every deployment:

1. Homepage loads successfully.
2. Room listings are displayed.
3. Availability search returns a response.
4. Room details open successfully.
5. Booking form accepts valid customer details.
6. Booking confirmation is displayed.
7. Admin login works with valid credentials.
8. Admin room and report pages load.

## 8. Recommended Regression Test Suite

Run regression tests before a release:

- Room availability across different date ranges
- Room price and fee calculations
- Guest form validation
- Booking confirmation and persistence
- Invalid and valid admin login
- Room inventory display
- Booking report accuracy
- Message viewing and read status
- API response validation
- Database consistency checks

## 9. Entry and Exit Criteria

### Entry Criteria
- Application is accessible.
- Test environment and required credentials are available.
- Test cases and test data are prepared.
- Required API and database access is available.

### Exit Criteria
- All critical test cases have been executed.
- Critical and high-severity defects are resolved or formally accepted.
- No unresolved critical booking or data-integrity issue remains.
- Test results and known limitations are documented.

## 10. Quality Metrics

- Total test cases designed
- Test cases executed
- Pass and fail percentage
- Defects by severity and priority
- API success and failure rates
- Automation coverage of critical workflows
- Regression test completion rate

## 11. Five Recommended Improvements

1. Improve booking-form validation messages by identifying the field associated with each error.
2. Display a booking reference, room details, guest name, and total price on the confirmation page.
3. Strengthen availability checks during booking submission to prevent double bookings.
4. Improve API error responses with consistent status codes and meaningful messages.
5. Add automated regression tests for room availability, booking creation, pricing, and admin access.

## 12. Assessment Execution Notes

This strategy describes the proposed testing approach. Actual execution results, defects, API coverage, and database findings should be recorded separately and should reflect only tests that were performed and verified.