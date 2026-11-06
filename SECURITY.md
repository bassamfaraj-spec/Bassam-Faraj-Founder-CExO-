# Security Policy

We take the security of our users and systems seriously. If you believe you’ve found a vulnerability, please follow the guidance below to report it responsibly.

## Reporting a Vulnerability
- Email: security@bassamfaraj.com
- Subject line: [SECURITY]
- Include:
  - A clear description of the issue and potential impact
  - Affected product and version (e.g., iOS app “Phoenix HovaN”, backend, website)
  - Steps to reproduce and proof-of-concept if available
  - Any relevant logs, screenshots, or network traces
  - Your contact information for follow-up
- If you require encryption, request our PGP key in your initial email.

### PGP Public Key (for encrypted reports)

Replace this placeholder with your real public key and fingerprint. Host the same key at https://phoenixhovan.com/pgp-public-key.asc and reference it in security.txt.

Fingerprint: `FFFF FFFF FFFF FFFF FFFF  FFFF FFFF FFFF FFFF FFFF`

## Account and Device Compromise Response

Use this checklist when phone, email, OpenAI/ChatGPT, Apple ID, or carrier compromise is suspected:

- Preserve evidence first: dates, screenshots, carrier messages, email headers, device alerts, and account login history.
- Rotate passwords from a trusted device, starting with Apple ID, email accounts, password manager, phone carrier, OpenAI, banking, and domain registrar accounts.
- Enable phishing-resistant MFA where available. Remove unknown trusted devices, recovery emails, forwarding rules, app passwords, OAuth grants, and API keys.
- Ask each carrier/VoIP provider for a port freeze, account PIN, SIM swap lock, call-forwarding review, device list review, and fraud case number.
- Confirm email sync by checking aliases, forwarding, filters, recovery contacts, DKIM/SPF/DMARC, mailbox rules, and connected mail clients.
- Update devices, inspect configuration profiles and MDM, remove unknown VPNs, reset network settings, and use Lockdown Mode if there is credible targeted spyware risk.
- If compromise remains credible after account recovery, back up critical files, erase and restore devices from trusted media, then re-add accounts one at a time.

## Stealth Privacy Shield

The repository now includes a `Stealth Privacy Shield` document generator for personal and business technology safety. Use it as a baseline checklist to:

- Protect devices, networks, apps, cloud accounts, and shared business systems with least-privilege access and strong authentication.
- Keep secrets, recovery data, and regulated or sensitive records out of source control and public collaboration channels.
- Maintain repeatable recovery steps for account compromise, data exposure, and provider escalation.

## Local Clean Sweep Scope

The in-app **System Clean Sweep** capability removes local generated artifacts, clears local entitlement cache state, and can reset communication/media controls to secure defaults.

- Scope is local to the app runtime and export directory.
- It does **not** directly wipe third-party websites, cloud services, carrier systems, hardware firmware, or external provider accounts.
- For external systems, use provider-side account controls, credential rotation, access revocation, and audit logs.

## High-Resolution and Realtime Communication Guardrails

For hi-resolution media and live communication workflows:

- Treat 20K/24K output as capability-gated and validate hardware, thermal, and bandwidth limits before broad rollout.
- Keep graceful fallback enabled so unsupported profiles downgrade safely instead of failing.
- Apply moderation, abuse controls, and privacy-safe logging when enabling live video, real-time text chat, and on-demand voice.

## Pilot Launch Safety for Coming-Soon Product Lines

For early-access live pilots:

- Enroll trusted pilot cohorts first, with clear terms and explicit moderation policy.
- Keep telemetry on join success, drop rates, abuse events, and media fallback behavior.
- Publish capability limits by device class so 20K/24K expectations stay accurate and testable.

## Room + Wi-Fi AR Deployment Safeguards

For whole-room experiences over Wi-Fi:

- Segment traffic for live sessions and moderation control paths.
- Use private-access invitation workflows and expiring join tokens.
- Keep least-privilege access for business and personal accounts; never hardcode Apple ID credentials.
- Keep lifestyle/body-oriented workflows non-medical and non-diagnostic unless reviewed by qualified professionals.
