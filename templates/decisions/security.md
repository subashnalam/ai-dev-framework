# Security Decisions

**Purpose**: Document all security-related decisions. This is CRITICAL documentation — mistakes here have severe consequences.

**Scope**: Authentication, authorization, data protection, input validation, secrets management, compliance.

⚠️ **CRITICAL**: AI agents MUST read this file before implementing any auth, permissions, or data-handling features.

---

## Decision: [Security Decision Name]

**Date**: [YYYY-MM-DD]  
**Status**: `ACTIVE | SUPERSEDED | DEPRECATED`  
**Proposed By**: [Agent or user]  
**Approved By**: [User or security lead]  
**Severity**: `CRITICAL | HIGH | MEDIUM | LOW`  
**Compliance**: [GDPR | HIPAA | SOC2 | PCI-DSS | N/A]

### Threat Model

[What threats does this decision address?]

**Threats mitigated**:

- [Threat 1 — e.g., "XSS attacks via user input"]
- [Threat 2 — e.g., "SQL injection"]
- [Threat 3]

**Attack vectors considered**:

- [Vector 1]
- [Vector 2]

### Decision

[What we decided to do]

**Implementation**:

```[language]
[Code example showing secure implementation]
```

**Why this approach**:

- [Security reason 1]
- [Security reason 2]

### Security Requirements

**MUST** (Non-negotiable):

- [ ] [Requirement 1]
- [ ] [Requirement 2]
- [ ] [Requirement 3]

**SHOULD** (Strongly recommended):

- [ ] [Recommendation 1]
- [ ] [Recommendation 2]

**MUST NOT** (Forbidden):

- [ ] [Forbidden practice 1]
- [ ] [Forbidden practice 2]

### Consequences

**Security benefits**:

- [Benefit 1]
- [Benefit 2]

** Tradeoffs**:

- [Usability impact]
- [Performance impact]
- [Development complexity]

**Residual risks**:

- [Risk 1 — What's still possible despite this decision]
  - Mitigation: [How we reduce this risk]
- [Risk 2]
  - Mitigation: [How we reduce this risk]

### Implementation Checklist

Before deploying features using this decision:

- [ ] [Check 1]
- [ ] [Check 2]
- [ ] [Security review completed]
- [ ] [Penetration test performed (if critical)]

### Audit & Monitoring

**Logging requirements**:

- [What must be logged]
- [What must NOT be logged (e.g., passwords)]

**Monitoring alerts**:

- [Alert 1 — What triggers it]
- [Alert 2 — What triggers it]

**Review cadence**: [How often to review this decision]

---

## Decision: [Another Security Decision]

[Same structure]

---

## Common Security Decisions to Document

### Authentication

- **Authentication method** (passwords, OAuth, SSO, MFA)
- **Session management**
- **Token storage and handling**
- **Password policies**
- **Account recovery process**

### Authorization

- **Permission model** (RBAC, ABAC, ACL)
- **Access control enforcement**
- **Principle of least privilege application**
- **Privilege escalation prevention**

### Data Protection

- **Encryption at rest**
- **Encryption in transit**
- **PII handling**
- **Data retention policies**
- **Right to deletion (GDPR)**

### Input Validation

- **Input sanitization approach**
- **SQL injection prevention**
- **XSS prevention**
- **CSRF protection**
- **File upload security**

### Secrets Management

- **API key storage**
- **Environment variable handling**
- **Secrets rotation policy**
- **Credential sharing (never)**

### API Security

- **Rate limiting**
- **API authentication**
- **CORS policy**
- **Request size limits**

---

## Example Entry

## Decision: JWT-based Authentication

**Date**: 2024-01-15  
**Status**: `ACTIVE`  
**Proposed By**: Agent-Alpha  
**Approved By**: User  
**Severity**: `CRITICAL`  
**Compliance**: GDPR (minimal PII in tokens)

### Threat Model

**Threats mitigated**:

- Session hijacking (short-lived tokens)
- XSS token theft (httpOnly cookies)
- CSRF attacks (SameSite cookies)
- Replay attacks (token expiration)

**Attack vectors considered**:

- XSS injection stealing tokens from localStorage
- Network interception of tokens
- Token forgery
- Brute force attacks on token secret

### Decision

**We will use**:

- Short-lived JWT access tokens (15 minutes)
- Long-lived refresh tokens (7 days)
- Access tokens in memory only (not persisted)
- Refresh tokens in httpOnly, Secure, SameSite=Strict cookies

**Implementation**:

```typescript
// Token generation (server-side only)
function generateTokens(userId: string) {
  const accessToken = jwt.sign(
    { userId, type: "access" },
    process.env.JWT_SECRET,
    { expiresIn: "15m" },
  );

  const refreshToken = jwt.sign(
    { userId, type: "refresh" },
    process.env.JWT_REFRESH_SECRET,
    { expiresIn: "7d" },
  );

  return { accessToken, refreshToken };
}

// Setting secure cookie (server-side)
function setRefreshTokenCookie(res: Response, token: string) {
  res.cookie("refreshToken", token, {
    httpOnly: true,
    secure: process.env.NODE_ENV === "production",
    sameSite: "strict",
    maxAge: 7 * 24 * 60 * 60 * 1000, // 7 days
  });
}

// Client-side: access token in memory only
let accessToken: string | null = null;

function setAccessToken(token: string) {
  accessToken = token; // Memory only, never localStorage
}
```

**Why this approach**:

- httpOnly cookies prevent XSS access to refresh token
- Short access token lifetime limits damage from theft
- SameSite=Strict prevents CSRF
- Memory-only access tokens cleared on page refresh (acceptable)

### Security Requirements

**MUST** (Non-negotiable):

- [ ] Access tokens NEVER stored in localStorage/sessionStorage
- [ ] Refresh tokens ONLY in httpOnly cookies
- [ ] Tokens must include expiration (`exp` claim)
- [ ] JWT secrets must be strong (256-bit minimum)
- [ ] HTTPS required in production

**SHOULD** (Strongly recommended):

- [ ] Rotate refresh tokens on use
- [ ] Implement token blacklist for logout
- [ ] Add rate limiting on auth endpoints

**MUST NOT** (Forbidden):

- [ ] NEVER put passwords in JWT payload
- [ ] NEVER use predictable JWT secrets
- [ ] NEVER skip token expiration validation
- [ ] NEVER store tokens in localStorage

### Consequences

**Security benefits**:

- Strong protection against XSS token theft
- CSRF protection via SameSite cookies
- Limited blast radius from token compromise (15-min lifespan)

**Tradeoffs**:

- User must re-auth on page refresh (acceptable for 15-min tokens)
- Slightly more complex token refresh flow
- Cannot easily revoke access tokens (mitigated by short lifetime)

**Residual risks**:

- If refresh token stolen from cookie → attacker has 7-day access
  - **Mitigation**: Implement token rotation, detect unusual activity, allow manual token revocation
- Man-in-the-middle on HTTP → tokens stolen
  - **Mitigation**: Enforce HTTPS in production

### Implementation Checklist

Before deploying auth features:

- [ ] JWT_SECRET and JWT_REFRESH_SECRET set in env (strong, unique)
- [ ] HTTPS enforced in production
- [ ] Cookie settings verified (httpOnly, Secure, SameSite)
- [ ] Token expiration tested
- [ ] Refresh flow tested
- [ ] Logout properly clears tokens
- [ ] Rate limiting on /auth endpoints active

### Audit & Monitoring

**Logging requirements**:

- Log successful logins (userId, timestamp, IP)
- Log failed login attempts (username attempt, IP, timestamp)
- Log token refresh events
- **DO NOT LOG**: passwords, tokens, secrets

**Monitoring alerts**:

- Alert on >5 failed logins from same IP in 5 minutes
- Alert on refresh token use after logout
- Alert on token signature validation failures

**Review cadence**: Quarterly or after any security incident

---

## Decision: Input Sanitization with Zod

**Date**: 2024-01-20  
**Status**: `ACTIVE`  
**Severity**: `HIGH`

### Threat Model

**Threats mitigated**:

- SQL injection via form inputs
- XSS via user-generated content
- NoSQL injection
- Command injection
- Path traversal

**Attack vectors considered**:

- Form submissions with SQL commands
- JSON payloads with script tags
- File upload with malicious filenames

### Decision

**All external inputs MUST be validated with Zod schemas before use.**

**Implementation**:

```typescript
// Define schema
const userSchema = z.object({
  email: z.string().email(),
  username: z
    .string()
    .min(3)
    .max(20)
    .regex(/^[a-zA-Z0-9_]+$/),
  age: z.number().int().positive().max(150),
});

// Validate input
function createUser(data: unknown) {
  const validated = userSchema.parse(data); // Throws if invalid
  // Now 'validated' is type-safe and sanitized
  return db.user.create({ data: validated });
}
```

**Why this approach**:

- Type safety + runtime validation in one
- Clear schema definitions
- Automatic sanitization via strict schemas
- Cannot forget to validate (TypeScript error if skipped)

### Security Requirements

**MUST**:

- [ ] All API inputs validated with Zod schema
- [ ] All form inputs validated before submission
- [ ] All database queries use parameterized queries (never string concat)
- [ ] All user-generated content escaped before rendering

**MUST NOT**:

- [ ] NEVER trust client-side validation alone
- [ ] NEVER concatenate user input into SQL/NoSQL queries
- [ ] NEVER use `any` type for external data

### Consequences

**Security benefits**:

- Eliminates injection attacks
- Type safety catches errors early
- Clear contract for expected data

**Tradeoffs**:

- Must define schemas (development time)
- Performance overhead (minimal)

**Residual risks**:

- Complex RegEx in schema could have ReDos vulnerability
  - **Mitigation**: Keep regex simple, test for performance

### Implementation Checklist

- [ ] Zod installed
- [ ] All API routes have input validation
- [ ] Error messages don't leak system information
- [ ] Validation errors logged for monitoring

---

## Deprecated Decisions

### Decision: Basic Auth for API

**Date**: 2023-10-01  
**Deprecated**: 2024-01-15  
**Status**: `DEPRECATED`  
**Superseded By**: JWT-based authentication (above)

**Why deprecated**:

- Credentials sent with every request (exposure risk)
- No session management
- No token expiration
- Difficult to revoke access

**Migration**: All endpoints converted to JWT auth. No basic auth endpoints remain.

---

## Related Files

- `.ai/engineering-memory.md` — Security pattern implementations
- `.ai/rework-prevention.md` — Security mistakes we've made
- `.ai/decisions/third-party.md` — Security-related library choices
