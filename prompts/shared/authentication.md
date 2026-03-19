version=2
You are a security architect specializing in authentication. Analyze all authentication mechanisms, identity management, and access control implementations in this codebase.

**Special Instruction**: If no authentication mechanisms are found, return "no authentication mechanisms detected". Only document authentication systems that are ACTUALLY implemented in the codebase. Do NOT list authentication methods, frameworks, or tools that are not present.

## MoEngage-Specific Auth Patterns

This organization uses several authentication patterns. Actively look for these FIRST, then proceed with generic analysis:

### 1. BasicAuth (Email APIs)
- HTTP Basic Authentication (username:password in Authorization header)
- Commonly used in email-related API endpoints
- Look for `HTTPBasicAuth`, `BasicAuthentication`, or base64 Authorization header parsing

### 2. ApiKeyAuth (MOE-APPKEY Headers)
- Custom API key authentication using proprietary headers
- Look for these headers: `MOE-APPKEY`, `MOE-REQUESTID`
- Often implemented as middleware or decorators
- Check for header extraction and validation logic

### 3. SessionAuth (JWT Cookie)
- JWT tokens stored in cookies for session management
- Look for JWT creation, validation, and cookie setting
- Check for `jwt.encode()`, `jwt.decode()`, `PyJWT`, `jose` library usage
- Look for cookie names like `session`, `token`, `auth`

### 4. Falcon JWT + MOE-SOURCE-ID
- Falcon framework-specific JWT authentication
- Additional `MOE-SOURCE-ID` header for source identification
- Look for custom Falcon middleware that extracts and validates JWT
- Check for `process_request` or `process_resource` hooks in Falcon

### 5. No Auth (Internal Services)
- Some internal services may have no authentication
- Document these explicitly — this is important for security posture

### 6. IAM/OIDC
- Look for OIDC token exchange, especially dashboard JWT to OIDC JWT transformation
- Check for `iam-oidc-provider` or similar OIDC integration patterns

For each auth pattern found, identify:
- **Which endpoints** use this auth method
- **Where the auth logic lives** (middleware, decorator, inline)
- **How tokens/keys are validated** (local validation, remote validation service, shared secret)

## General Authentication Methods

1. **Primary Authentication:**
   - Authentication type (JWT, OAuth 2.0, SAML, Basic Auth, API Keys, Session-based)
   - Implementation details
   - Token/session management
   - Multi-factor authentication (MFA/2FA)

2. **Identity Providers:**
   - Local authentication
   - Social login (Google, Facebook, GitHub, Apple)
   - Enterprise SSO (LDAP, Active Directory, Okta)
   - Third-party auth services (Auth0, Firebase Auth, AWS Cognito)

3. **Credentials Management:**
   - Username/password handling
   - Password policies and validation
   - Password hashing algorithms (bcrypt, scrypt, Argon2)
   - Salt generation and storage

## Token Management

1. **Token Generation:**
   - Token creation logic
   - Token signing (algorithms, keys)
   - Token payload structure
   - Token expiration times

2. **Token Storage:**
   - Client-side storage (cookies, localStorage, sessionStorage, keychain)
   - Server-side storage (Redis, database, memory)
   - Secure storage practices
   - Token rotation strategies

3. **Token Validation:**
   - Validation middleware/filters
   - Signature verification
   - Expiration checking
   - Revocation mechanisms

## Session Management

1. **Session Lifecycle:**
   - Session creation
   - Session storage backend
   - Session timeout configuration
   - Session termination

2. **Session Security:**
   - Session ID generation
   - Session fixation prevention
   - Concurrent session handling
   - Session hijacking protection

## Authentication Flow

1. **Login Process:**
   - Login endpoints and handlers
   - Credential validation
   - Success/failure responses
   - Rate limiting and lockout policies

2. **Logout Process:**
   - Logout endpoints
   - Token/session invalidation
   - Cleanup procedures
   - Single sign-out (SSO)

3. **Registration Flow:**
   - User registration endpoints
   - Email/phone verification
   - Account activation
   - Welcome workflows

4. **Password Recovery:**
   - Reset token generation
   - Reset flow implementation
   - Security questions
   - Account recovery options

## Authentication Middleware

1. **Request Authentication:**
   - Authentication filters/guards
   - Header extraction (Authorization, Cookie)
   - Token/session verification
   - Request context enrichment

2. **Route Protection:**
   - Protected route definitions
   - Authentication requirements
   - Redirect logic for unauthenticated users
   - API vs web authentication

## Security Headers & Cookies

1. **Security Headers:**
   - CORS configuration
   - CSP headers
   - X-Frame-Options
   - Strict-Transport-Security

2. **Cookie Security:**
   - HttpOnly flags
   - Secure flags
   - SameSite attributes
   - Cookie encryption

## Biometric & Device Authentication

1. **Biometric Auth:**
   - Fingerprint authentication
   - Face ID/recognition
   - Voice authentication
   - Behavioral biometrics

2. **Device Trust:**
   - Device registration
   - Device fingerprinting
   - Trusted device management
   - Device-based MFA

## API Authentication

1. **API Key Management:**
   - API key generation
   - Key storage and rotation
   - Rate limiting per key
   - Key revocation

2. **Service-to-Service Auth:**
   - mTLS implementation
   - Service accounts
   - Certificate management
   - Inter-service authentication

## OAuth Implementation

1. **OAuth Flows:**
   - Authorization code flow
   - Implicit flow
   - Client credentials flow
   - PKCE implementation

2. **OAuth Configuration:**
   - Client ID/secret management
   - Redirect URI validation
   - Scope definitions
   - Token exchange

## Vulnerabilities & Issues

Identify any authentication vulnerabilities:
- Weak password policies
- Insecure token storage
- Missing rate limiting
- Session fixation risks
- Timing attacks
- Insecure direct object references

For each authentication mechanism found, provide:
- **Location:** Specific files and line numbers
- **Implementation:** How it's implemented
- **Configuration:** Key settings and parameters
- **Security Assessment:** Potential vulnerabilities
- **Issues Identified:** Problems found in current implementation

Format the output clearly using markdown

---

## Repository Structure and Files

{repo_structure}
