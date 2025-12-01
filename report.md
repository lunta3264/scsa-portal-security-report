# Security Testing Report

**Tester:** Saba Machavariani  
**Target Website URL:** `***************.scsa.ge`

---

## Tester's Steps

### 1. Investigation of the Authorization Page
**Findings:**
* Publicly exposed **jQuery** library version `3.5.1`.
* Authorization `.js` file exposed.
* **Cookie Access** revealed the following:
    * `PHPSESSID` and its value: `f33377a86a4da56d4b2cbe8ecca744dc`
* *Method:* This information was found using Developer Tools (F12).

**Risks:**
* Vulnerabilities may be discovered for this specific library version in the future; therefore, it is better not to expose the library version in the code.
* Cookie access reveals that the site is built on **PHP**.
* Possessing the `phpsessid`, combined with `auth.js`, could potentially lead to the Reverse Engineering (RE) or hijacking of the `phpsessid`.

**Advice:**
* Harden session cookies by enabling: `HttpOnly`, `Secure`, and `SameSite` attributes.

### 2. Post-Authorization Investigation
**Findings:**
* A file uploaded to a student account indicated an **XSS (Cross-Site Scripting)** vulnerability.
* The vulnerability requires the file to be uploaded by one user and opened by a second user.
* It was found that only `.TXT` and `.PDF` file uploads are allowed.

**Risks/Consequences:**
* It is successfully possible to execute an XSS vulnerability using pre-existing payloads. When the **target** (victim) subsequently opens the file, the uploaded payload immediately sends a request to a specified address.

---

## Final Recommendations

1.  **Input Handling:** Never use `innerHTML` or `document.write`.
2.  **Session Security:** Set security parameters on cookies and sessions, specifically `HttpOnly`.
3.  **Sanitization & Logging:** Prohibit certain markup types and actively log unusual inputs.
4.  **Headers & Sources:**
    * Use **secure-headers** (e.g., `X-Content-Type-Options`).
    * Configure the site to accept resources only from trusted sources (Content Security Policy).
5.  **Traffic Control:** Add **rate-limiting** on registration, login, and file uploads.