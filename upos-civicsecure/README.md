# UPOS — Uganda Police Operations System

**Smart Policing. Safer Communities.**

A cross-platform digital governance solution modernising the operational interface between Uganda Police Force and Ugandan citizens.

---

## Overview

UPOS is a mobile and web application that transforms paper-based policing workflows into a transparent, real-time digital service accessible from any smartphone.

The platform serves two user groups:

- **Citizens** — report incidents, track cases, access police services
- **Police Officers & Administrators** — manage workflows, assign cases, analyse crime data

---

## Features

### Citizen Interface
- Digital incident reporting across 10 crime categories
- Photo and document evidence upload
- Anonymous reporting option
- Real-time case tracking with full status timeline
- Emergency contacts with one-tap dialling
- Nearby police station locator with navigation
- Service appointment booking
- Safety alerts and public notices

### Officer & Admin Interface
- Live incident management queue with filters
- Officer assignment panel
- Case status updates with timestamped audit trail
- Internal officer notes
- Analytics dashboard with charts
- Public alert publishing
- Role-based access control (RBAC)

---

## Technology Stack

| Layer | Technology |
|-------|-----------|
| Frontend | Flutter 3.x (Dart) |
| Backend | Google Firebase |
| Database | Cloud Firestore |
| Authentication | Firebase Auth |
| File Storage | Firebase Cloud Storage |
| State Management | Flutter Riverpod |
| Navigation | GoRouter |
| Charts | FL Chart |

---

## Architecture

```
Presentation  →  Flutter App (Android / iOS / Web)
Application   →  Firebase Cloud Functions + Auth
Data          →  Cloud Firestore + Firebase Storage
```

All data in transit encrypted via TLS 1.3.
All data at rest encrypted via AES-256.

---

## User Roles

| Role | Permissions |
|------|-------------|
| Citizen | Submit reports, track cases, book appointments |
| Officer | View and update assigned reports |
| Station Admin | Manage station, publish alerts, view analytics |
| Super Admin | Full system access and audit logs |

---

## Security

- Firebase Auth with JWT session tokens
- Server-side Firestore Security Rules enforcing RBAC
- Immutable audit log for all system actions
- Anonymous reporting to protect whistleblowers
- Private encrypted Firebase Storage for evidence files

---

## Live Demo

**Web App:** https://civic-14aaf.web.app

| Role | Email | Password |
|------|-------|----------|
| Citizen | citizen@demo.com | demo123 |
| Admin | admin@demo.com | admin123 |

---

## Repository

This repository contains the public-facing code components of UPOS including data models, theme system, and configuration files.

Full source code is available under NDA for government evaluation purposes.
Contact: mbaasajoel64@gmail.com

---

## Developer

**Mbaasa Joel**
Lead Innovator — Redbrick Cloud Solutions Ltd
Kampala, Uganda
mbaasajoel64@gmail.com | +256 765 734 754

---

## License

© 2026 Redbrick Cloud Solutions Ltd — All Rights Reserved

Full source code available under NDA upon request.
