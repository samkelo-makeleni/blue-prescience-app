# Project Documentation and Change Log

This document records the key changes made to the Blue Prescience app and serves as the central place for tracking documentation updates.

## Change Log

### 2026-06-02

- Added `ContactPage` with a full contact form and `/contact` route.
- Added `EvaluatePage` with a school evaluation form and `/evaluate` route.
- Added `AppLogo` widget that loads `assets/images/blue-logo.png`.
- Configured `flutter_launcher_icons` in `pubspec.yaml` to generate app icons from `assets/images/blue-logo.png`.
- Enabled `remove_alpha_ios: true` for iOS launcher icons.
- Generated Android and iOS launcher icons successfully.
- Added documentation guidance to keep future changes recorded in `DOCUMENTS.md`.

### 2026-06-03

- Minimized app logo by reducing default size from 42 to 32.
- Reduced app bar logo size from 44 to 36 for a more compact appearance.

## Documentation Practice

- All future UI, route, or asset changes should be briefly summarized here.
- When adding a new screen, route, or major feature, include the date, files changed, and a short description.
- Use this file as the first reference for understanding recent project changes.

---

# BLUE PRESCIENCE CLIENT INTERACTION MOBILE APPLICATION

## Comprehensive Business Requirements Document (BRD), System Requirements Specification (SRS), Architecture Design & Product Roadmap
**Version:** 1.0
**Date:** June 2026
**Prepared For:** Blue Prescience Product & Development Team

---

# TABLE OF CONTENTS

1. Document Control
2. Executive Summary
3. Business Background
4. Vision Statement
5. Strategic Objectives
6. Stakeholder Analysis
7. User Personas
8. Business Requirements
9. Functional Requirements (Detailed Modules)
10. Non-Functional Requirements
11. Current State Analysis
12. Future State Vision
13. Use Case Catalogue
14. User Stories & Acceptance Criteria
15. Dashboard Specification
16. Financial Reporting Module
17. Source Document Management
18. Financial Health Monitoring
19. Audit Readiness Management
20. Audit Query Management
21. Remedial Action Management
22. AI Advisory Assistant
23. Client Engagement Module
24. Role-Based Access Control
25. System Architecture (MVVM)
26. Application Architecture Design
27. Flutter Project Structure
28. Domain Model Specifications
29. Database Design
30. API Specification
31. Security Architecture
32. Integration Requirements
33. Analytics & Reporting
34. Wireframe Specifications
35. Testing Strategy
36. Acceptance Criteria
37. Deployment Strategy
38. Risk Assessment
39. Assumptions & Constraints
40. Implementation Roadmap
41. Sprint Plan
42. Change Log
43. Appendices (Use Cases, Data Dictionary, Glossary)
44. Future Enhancements
45. Conclusion

---

## 1. DOCUMENT CONTROL
This document defines the full business, system, and technical requirements for the Blue Prescience platform. It serves as the authoritative reference for product development, architecture design, and implementation planning. Versioning, approval, and change control are captured in Section 42.

## 2. EXECUTIVE SUMMARY
Blue Prescience is a mobile-first platform (with web-admin) that centralizes financial governance for schools: reporting, audit readiness, document management, remedial tracking, and AI-assisted advisory. The mobile app targets school stakeholders and consultants for data capture, approvals, and timely advisory interactions.

## 3. BUSINESS BACKGROUND
Schools operate with fragmented financial systems and limited audit-readiness processes. Blue Prescience consolidates records, automates compliance checks, provides audit-trails and connects schools with advisory workflows to remediate control gaps.

## 4. VISION STATEMENT
To transform school financial governance through real-time intelligence, automated compliance monitoring, and AI-assisted advisory systems.

## 5. STRATEGIC OBJECTIVES
- Centralize financial records and reporting
- Increase audit-readiness and reduce cycle time
- Improve transparency and role accountability
- Provide AI-assisted advisory for remediation and risk
- Enable timely consultant engagement and evidence collection

## 6. STAKEHOLDER ANALYSIS
- School Principals: decision-makers, need snapshot dashboards and approvals
- Finance Managers: prepare reports, upload documents, reconcile
- Compliance Officers: monitor audit readiness and remedial tasks
- Operations Coordinators: manage documents and evidence
- Consultants: review, advise, escalate
- District Finance Authorities: aggregated reporting and oversight
- System Administrators: manage users, roles, integrations

## 7. USER PERSONAS
- Finance Leader: high-frequency reporter and reviewer
- Compliance Officer: task and audit tracker consumer
- Operations Coordinator: document uploader and validator
- Consultant: advisor who triages queries and assigns remedial tasks

## 8. BUSINESS REQUIREMENTS
- Single source of truth for financial ledgers and reports
- End-to-end audit evidence management (upload, tag, reconcile)
- Workflow for audit queries and remedial action tracking
- AI advisory assistant for Q&A and remediation suggestions
- Role-based access and approval workflows
- Secure, auditable logs and version control for documents

## 9. FUNCTIONAL REQUIREMENTS (DETAILED MODULES)
See modules below; each module includes capabilities, actors, triggers, success criteria.

### A. Financial Reporting
- Quarterly and monthly report creation and submission
- Income & expenditure ledger import (CSV, XLSX)
- Automated variance calculations and flagging
- Export to PDF and Excel formats

### B. Source Document Management
- Upload via mobile camera or file picker
- Metadata tagging (period, account, report, uploader)
- Version control with timestamped audit trail
- Reconciliation engine matching documents to transactions

### C. Financial Health Monitoring
- Composite financial health score (configurable rules)
- Trend charts: cashflow, reserves, expense ratios
- Benchmarks against peer schools and targets

### D. Audit Readiness
- Readiness scoring with drill-down indicators
- Automated checklist with per-item evidence links
- Historical trends and gap tracking

### E. Audit Queries
- Create, assign, track query lifecycle
- Attach evidence and comments
- Escalation rules and SLAs

### F. Remedial Actions
- Task creation, assignee, due date, dependencies
- Progress tracking and attachments
- Escalation and closure workflow

### G. AI Advisory
- Natural language Q&A over knowledge base and uploaded policies
- Suggest remediation steps and priority ranking
- Provide suggested response drafts for queries

### H. Client Engagement
- In-app messaging, notifications and scheduled video consults
- Activity feed and audit notes

## 10. NON-FUNCTIONAL REQUIREMENTS
- Performance: app UI should load primary dashboard within 2s on modern devices; APIs respond within 300ms p95 under expected load.
- Scalability: support multi-tenant orgs (district → schools) and scale to thousands of schools.
- Availability: 99.9% for backend services; graceful offline mode for mobile clients.
- Security: data-at-rest encryption, TLS 1.2+ in transit, RBAC, audit logs, MFA for admins.
- Compliance: data retention configurable, support for export for auditors.
- Maintainability: clear module boundaries, MVVM architecture, comprehensive tests.
- Localization: support English (en) and regional variants; design for i18n.
- Accessibility: WCAG AA compliance on UI elements.

## 11. CURRENT STATE ANALYSIS
- Existing manual spreadsheets and file folders
- Fragmented document workflow and inconsistent tagging
- Limited visibility into remedial actions

## 12. FUTURE STATE VISION
- Unified platform replacing manual spreadsheets
- Real-time readiness scoring and evidence linkage
- Integrated AI advisory reducing consultant back-and-forth

## 13. USE CASE CATALOGUE (SAMPLE)
- UC-001: Upload source document and tag to report
- UC-002: Create audit query and assign to school
- UC-003: Run readiness scan for quarter and generate checklist
- UC-004: Consultant provides advisory note and creates remedial action

## 14. USER STORIES & ACCEPTANCE CRITERIA
- As a Finance Manager, I can upload a scanned invoice and tag it to an expenditure line so I can reconcile the expense. Acceptance: upload completes, metadata saved, document visible in reconciliation view.
- As a Compliance Officer, I can view readiness score and drill into missing evidence. Acceptance: score computed, missing items list shows per-item evidence links.

## 15. DASHBOARD SPECIFICATION
- Role-aware dashboard widgets: readiness score, outstanding queries, remedials due, cash position
- Interactive charts (time-series, cohort benchmarks) with filter, export
- Widget layout configurable per role and saved as templates

## 16. FINANCIAL REPORTING MODULE
- Data ingestion: manual entry, CSV import, API sync
- Reporting templates mapped to statutory requirements
- Automated journal entries for reconciliations

## 17. SOURCE DOCUMENT MANAGEMENT
- Document lifecycle states: Uploaded → Validated → Linked → Archived
- OCR text extraction to enable search and automated matching
- Retention & purge policies per configuration

## 18. FINANCIAL HEALTH MONITORING
- Score components: liquidity, reserves, variance, compliance
- Scoring rules engine: threshold-driven with weighted components
- Alerts and periodic reports sent to stakeholders

## 19. AUDIT READINESS MANAGEMENT
- Readiness checklists per reporting period
- Evidence linking to checklist items and auto-verification where possible
- Audit-ready export packaging (ZIP + manifest)

## 20. AUDIT QUERY MANAGEMENT
- Query types, priority, SLA, owner
- Threaded comments, attachments, and status history
- Automated reminders and escalation paths

## 21. REMEDIAL ACTION MANAGEMENT
- Task templates for common remediation items
- Dependencies and recurrence (monthly, quarterly)
- Closure verification by Compliance Officer

## 22. AI ADVISORY ASSISTANT
- Capabilities: Q&A, remediation suggestions, policy lookup, draft responses
- Data sources: uploaded documents, knowledge base, product policies
- Safety: advisory suggestions are recommendations — record confidence and citation

## 23. CLIENT ENGAGEMENT MODULE
- Secure messaging with attachments
- Notification channels: in-app, email, SMS (via configurable providers)
- Session scheduling and recording metadata (video consults optional)

## 24. ROLE-BASED ACCESS CONTROL (RBAC)
- Role definitions: Admin, Consultant, FinanceManager, ComplianceOfficer, Coordinator, ReadOnly
- Permission matrix: CRUD permissions scoped to organization and school
- Audit trail for privilege changes

## 25. SYSTEM ARCHITECTURE (MVVM)
- Mobile App: Flutter with MVVM (View: Widgets, ViewModel: state & logic, Model: domain objects)
- Backend: RESTful API (or GraphQL) microservice(s), Auth Service, Document Service, AI Service
- Data Layer: relational DB for core data, object store for documents
- Integration Layer: message queue for async processing (reconciliation, OCR)

## 26. APPLICATION ARCHITECTURE DESIGN
- Client: Flutter app (iOS/Android/web-lite) using provider/riverpod for state management
- API Gateway: authentication, rate-limiting
- Services: Users, Reports, Documents, Queries, Remediation, Analytics, AI
- Observability: centralized logging, metrics (Prometheus/Grafana), tracing (OpenTelemetry)

## 27. FLUTTER PROJECT STRUCTURE (RECOMMENDED)
- lib/
	- main.dart (app bootstrap)
	- app.dart (routing & theme)
	- core/ (constants, network, utils)
	- models/ (domain models)
	- viewmodels/ (state + logic)
	- views/ (pages/screens)
	- widgets/ (reusable widgets)
	- services/ (API clients, local DB access)
	- data/ (repositories, mappers)

## 28. DOMAIN MODEL SPECIFICATIONS (HIGHLIGHTS)
- User {id, name, role, orgId, email, phone}
- School {id, name, districtId, metadata}
- Report {id, schoolId, period, type, status, submittedBy}
- Document {id, reportId, schoolId, uploaderId, type, url, ocrText, version}
- Query {id, subject, status, assigneeId, relatedDocs[]}
- RemedialAction {id, title, description, assigneeId, dueDate, status}

## 29. DATABASE DESIGN (OVERVIEW)
- Use a relational DB (Postgres) for transactional data
- Key tables: users, orgs, schools, reports, transactions, documents (metadata), queries, remedials, audit_log
- Documents stored in object store (S3-compatible); metadata in DB
- Indexing strategy for OCR text (e.g., Elasticsearch or Postgres full-text)

## 30. API SPECIFICATION (SUMMARY)
- Auth: `POST /auth/login`, `POST /auth/refresh`, `POST /auth/verify`
- Users: `GET /users`, `GET /users/:id`, `POST /users`, `PUT /users/:id`
- Reports: `GET /schools/:id/reports`, `POST /reports`, `GET /reports/:id`
- Documents: `POST /documents` (multipart), `GET /documents/:id`, `POST /documents/:id/ocr`
- Queries: `POST /queries`, `GET /queries`, `PATCH /queries/:id`
- Remedials: `POST /remedials`, `GET /remedials`, `PATCH /remedials/:id`
- AI: `POST /ai/query` (returns suggestions, confidence, citations)

## 31. SECURITY ARCHITECTURE
- Authentication: JWT-based with refresh tokens, OAuth2 for third-party integrations
- Authorization: RBAC with org-scoped permissions
- Data protection: AES-256 for sensitive fields at rest; TLS 1.2+ for transit
- Key management: use cloud KMS for secrets and keys
- Logging: immutable audit logs for critical actions

## 32. INTEGRATION REQUIREMENTS
- Payment providers (if needed) via secure connectors
- Identity providers (SSO) via SAML/OIDC
- Document store (S3), OCR provider (Tesseract or cloud OCR), Email/SMS (Twilio/SendGrid)
- District-level reporting via scheduled export (CSV/API)

## 33. ANALYTICS & REPORTING
- Event-based analytics (user actions, uploads, reconciliations)
- Key reports: readiness over time, remedial closure rates, financial health trends
- Export formats: CSV, Excel, PDF

## 34. WIREFRAME SPECIFICATIONS
- Dashboard: top-row KPIs, readiness gauge, outstanding items list
- Report view: summary, ledger table, attachments column
- Document upload flow: capture → metadata → link to report
- Query detail: thread, evidence, timeline

## 35. TESTING STRATEGY
- Unit tests for ViewModels and business logic
- Integration tests for APIs and DB interactions
- E2E tests (Smoke) covering critical workflows
- Accessibility and performance testing for mobile
- Test data and test automation in CI pipeline

## 36. ACCEPTANCE CRITERIA
- All critical flows (upload, report submission, query lifecycle, remedial closure) pass E2E tests
- Performance targets met under representative load
- Security review passes (pen-test, code scan)

## 37. DEPLOYMENT STRATEGY
- Environments: dev → staging → production
- CI/CD: PR-based builds, tests, and automated deployments
- Backups: nightly DB backups + daily document store snapshots
- Rollback strategy via deploy tags and database migration rollbacks

## 38. RISK ASSESSMENT
- OCR reliability and matching false positives — mitigate via manual review workflows
- Data privacy and retention regulations — mitigate via retention policy controls and export tools
- Offline data capture syncing conflicts — mitigate using conflict resolution strategies and last-write-wins with audit trails

## 39. ASSUMPTIONS & CONSTRAINTS
- Schools have intermittent but available internet access; offline-first mobile support required
- Primary language: English for MVP; i18n planned for later releases
- Sensitive financial data must remain within configured jurisdictions (data residency)

## 40. IMPLEMENTATION ROADMAP (HIGH-LEVEL)
- Phase 0 (M0) — Project setup, auth, basic data models (4 weeks)
- Phase 1 (M1) — Document upload, user management, basic reporting (8 weeks)
- Phase 2 (M2) — Audit readiness, queries, remedial workflows (8 weeks)
- Phase 3 (M3) — AI advisory MVP, analytics, exports (6 weeks)
- Phase 4 (M4) — Scale, integrations, hardening, accessibility, localization (6 weeks)

## 41. SPRINT PLAN (EXAMPLE 12-WEEK RELEASE)
- Sprint 0: Setup CI, repo skeleton, auth, base models
- Sprint 1: Document upload flow, storage integration
- Sprint 2: Reporting UX, reconciliation engine basics
- Sprint 3: Query lifecycle and remedial tasks
- Sprint 4: AI advisory integration (MVP) and analytics
- Sprint 5: Hardening, tests, staging release

## 42. CHANGE LOG
- See top-of-file `Change Log` for daily updates. Major document version changes tracked here.

## 43. APPENDICES
- Appendix A: Use Case Definitions (full list)
- Appendix B: Data Dictionary (table of fields and types)
- Appendix C: Glossary (terms and abbreviations)

## 44. FUTURE ENHANCEMENTS
- Advanced AI: automated remediation playbooks and auto-resolution (with human approval)
- Predictive analytics for budget shortfalls
- District-level dashboards and benchmarking marketplace

## 45. CONCLUSION
This BRD/SRS provides a complete blueprint to build the Blue Prescience mobile application aligned with audit-readiness and advisory objectives. The document is intentionally technology-agnostic in early sections and prescriptive in architecture and roadmap sections to enable immediate engineering planning and estimates.

---

End of BRD document. Update the `Change Log` when sections are revised.
