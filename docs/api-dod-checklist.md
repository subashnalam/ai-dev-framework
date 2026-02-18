# API Definition of Done Checklist

**Purpose**: Quality gates for API endpoint development. Use this before marking any API work as "done".

---

## Core Functionality

### Endpoint Behavior

- [ ] Endpoint responds with correct HTTP status codes
  - `200` for successful GET/PATCH
  - `201` for successful POST (resource created)
  - `204` for successful DELETE
  - `400` for invalid input
  - `401` for unauthenticated
  - `403` for unauthorized (authenticated but no permission)
  - `404` for resource not found
  - `500` for server errors

- [ ] Request body validation implemented
  - All required fields enforced
  - Type validation for all fields
  - Invalid input returns clear error messages

- [ ] Response format consistent with API standards
  - Success responses include data
  - Error responses include error message and code
  - Timestamps in ISO format
  - IDs are consistent type (UUID, numeric, etc.)

---

## Data Integrity

- [ ] Database transactions used where appropriate
  - Multi-step operations are atomic
  - Rollback on any step failure

- [ ] Data validation on server-side
  - **Never trust client-side validation alone**
  - SQL/NoSQL injection prevented
  - XSS prevented (input sanitization)

- [ ] Referential integrity maintained
  - Foreign keys validated
  - Cascade deletes configured if needed
  - Orphaned records prevented

- [ ] Idempotency considered
  - POST requests with same data don't create duplicates
  - PUT/PATCH requests can be safely retried
  - DELETE requests don't error if already deleted

---

## Security

- [ ] Authentication enforced (if required)
  - Protected endpoints check auth token
  - Unauthenticated requests rejected with `401`

- [ ] Authorization enforced (if required)
  - User permissions checked
  - Users can only access their own data (or authorized data)
  - Unauthorized requests rejected with `403`

- [ ] Input sanitized
  - All user inputs validated and sanitized
  - No SQL/NoSQL injection possible
  - No command injection possible

- [ ] Sensitive data protected
  - Passwords never returned in responses
  - API keys/tokens never logged
  - PII handled according to privacy policy

- [ ] Rate limiting considered
  - Expensive operations have rate limits
  - Prevents abuse

---

## Performance

- [ ] Database queries optimized
  - No N+1 queries
  - Appropriate indexes exist
  - Query time acceptable (test with realistic data volume)

- [ ] Response time acceptable
  - Target: < 200ms for simple queries
  - Target: < 500ms for complex queries
  - Target: < 2000ms for very heavy operations

- [ ] Pagination implemented (if returning lists)
  - Default page size reasonable (e.g., 20-50)
  - Maximum page size enforced (e.g., 100)
  - Offset or cursor-based pagination

- [ ] Unnecessary data not returned
  - Only requested fields included
  - Avoid over-fetching (don't return entire related objects if not needed)

---

## Error Handling

- [ ] All errors caught and handled
  - No uncaught exceptions
  - Stack traces not exposed to clients (production)
  - Errors logged for debugging

- [ ] Error responses consistent
  - Same format for all errors
  - Clear, actionable error messages
  - Error codes for programmatic handling

- [ ] Edge cases handled
  - Empty results (return empty array, not error)
  - Missing optional fields (don't crash)
  - Malformed requests (clear error message)

---

## Testing

- [ ] Unit tests written
  - Core business logic tested
  - Edge cases covered
  - Test coverage >80% for critical paths

- [ ] Integration tests written
  - Full request/response cycle tested
  - Database interactions tested
  - Authentication/authorization tested

- [ ] Error cases tested
  - Invalid input tested
  - Unauthenticated requests tested
  - Unauthorized requests tested
  - Not found cases tested

- [ ] Manual testing completed
  - Tested with Postman/Insomnia/curl
  - Tested happy path
  - Tested error cases

---

## Documentation

- [ ] API endpoint documented
  - Method, path, description
  - Request body schema (if applicable)
  - Query parameters (if applicable)
  - Response schema
  - Possible error responses

- [ ] Examples provided
  - Sample request (curl or code)
  - Sample successful response
  - Sample error response

- [ ] OpenAPI/Swagger updated (if using)

---

## Code Quality

- [ ] Code follows project patterns
  - Matches existing API structure
  - Uses established validation patterns
  - Uses established error handling patterns

- [ ] No linter errors
  - ESLint/Pylint/etc. passes
  - No warnings (or documented exceptions)

- [ ] No type errors (if using TypeScript/typed language)
  - TypeScript compiles without errors
  - No use of `any` type (or justified exceptions)

- [ ] Code reviewed (if team environment)
  - Peer review completed
  - Feedback addressed

---

## Deployment Readiness

- [ ] Environment variables configured
  - Required env vars documented
  - No hardcoded secrets

- [ ] Database migrations created (if schema changed)
  - Migration file created
  - Migration tested on staging
  - Rollback migration exists

- [ ] Backward compatibility maintained (if existing endpoint)
  - Existing clients won't break
  - Or deprecation notice added

- [ ] Monitoring/logging configured
  - Important operations logged
  - Errors logged with context
  - No sensitive data in logs

---

## Checklist Summary

**Before marking API work as done, confirm**:

- ✅ Functionality complete and tested
- ✅ Security enforced (auth, input validation)
- ✅ Performance acceptable
- ✅ Errors handled gracefully
- ✅ Tests pass (unit + integration)
- ✅ Documentation updated
- ✅ Code quality standards met
- ✅ Ready for deployment

**If ANY item unchecked → work is NOT done.**
