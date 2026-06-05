# Business and System Analysis for Blue Prescience App

## Purpose

This document captures the business goals, user needs, functional scope, system architecture, and implementation considerations for the Blue Prescience app from both a Business Analyst and System Analyst perspective.

## Business Summary

Blue Prescience is a school finance advisory platform designed to help educational institutions manage financial governance, compliance readiness, operational resilience, and strategic decision-making.

### Primary business goals

- Provide school administrators with a consolidated dashboard for finance, compliance, and operational health.
- Simplify access to advisory, reporting, and remedial support workflows.
- Offer a modern digital front door for monitoring financial risk and making evidence-based decisions.
- Enable structured navigation between core school finance services.

### Key stakeholders

- School finance directors
- Headteachers and principals
- District or trust finance teams
- Advisory consultants and audit teams
- Support staff and operations managers

## User Personas

### Finance Leader

- Needs quick visibility into financial performance and risk.
- Wants actionable summaries of reporting, variance, and remedial actions.
- Uses the app to prioritize audit readiness and financial controls.

### Compliance Officer

- Needs a centralized place to monitor compliance status and evidence.
- Uses assessment and self-evaluation pages to benchmark readiness.
- Requires clear access to documentation and advisory services.

### Operations Coordinator

- Wants simple workflows for asset management, support, and document retrieval.
- Looks for notifications around tasks, deadlines, and action items.

## Functional Scope

### Core capabilities delivered

- Dashboard overview with hero cards and quick navigation tiles
- Navigation routes for:
  - Financial reporting
  - Compliance monitoring
  - Support services
  - Consulting services
  - Source document access
  - Asset registry
  - Variance analysis
  - Remedial actions
  - Notifications
- Static information pages for About, Services, News, Contact, and Self Evaluation

### Non-functional considerations

- Responsive UI layout across phone, tablet, and desktop widths
- Consistent brand styling through central theme configuration
- Maintainable architecture using MVVM and Provider dependency injection
- Clean separation between view layer, view models, services, and repositories

## System Analysis

### Current architecture

- `lib/main.dart` starts the app
- `lib/app.dart` defines the `MaterialApp`, global theme, and route map
- `lib/core/providers/provider_setup.dart` wires service and view model providers
- `lib/core/theme/app_theme.dart` and `lib/core/constants/app_colors.dart` define branding and component styling
- `lib/views/` contains screens by functional area
- `lib/viewmodels/` contains `ChangeNotifier` classes for state management
- `lib/data/` contains repositories, services, and local storage abstractions
- `lib/widgets/` and `lib/shared/components/` contain reusable UI components

### Application flow

1. User launches the app.
2. `MyApp` builds `MaterialApp` with `DashboardPage` as home.
3. `ProviderSetup` makes services and view models available across the widget tree.
4. User navigates using the app bar or cards to reach functional screens.
5. Each screen accesses shared view models or services through Provider.

### Data flow

- Services depend on an API client and provide data access methods.
- Repositories wrap service interactions and expose data operations to view models.
- View models consume repositories and notify UI listeners on state changes.
- UI screens render reactive content based on view model state.

## System Design Notes

### Reusable components

- App bar navigation is centralized in `lib/shared/components/app_bar_widget.dart`
- Section headers, hero cards, and navigation tiles are factored into reusable widgets
- This supports faster feature expansion and consistent presentation

### Service and repository layering

- `ProviderSetup` currently registers stubbed and fake data dependencies
- Real backend integration should preserve the service → repository → view model flow
- Local storage is abstracted to allow future persistence and authentication support

### Routing strategy

- Named routes are defined in `lib/app.dart`
- The dashboard remains the entrypoint while informational pages use a shared `InfoPage`

## Risks and Assumptions

### Risks

- Current placeholder content may not reflect final business rules for finance and compliance
- No real authentication or authorization is implemented yet
- Data service stubs may hide edge cases in error handling and offline behavior
- Responsive layout and accessibility are not fully validated

### Assumptions

- The app is intended as a prototype or MVP for school finance advisory workflows
- Future enhancements will include authenticated access, real analytics, and document management
- The current route structure is a valid baseline for expanding functional modules

## Recommended Next Steps

1. Define detailed business requirements for each major screen.
2. Add domain models for financial reports, audit artifacts, documents, assets, and notifications.
3. Implement real API integrations and repository methods.
4. Add authentication, user roles, and secure data access.
5. Create acceptance criteria and test cases for dashboard, reporting, and compliance workflows.
6. Extend the UI with real content, metrics, and task-driven user journeys.

## Traceability

This documentation is intended to complement the existing codebase by aligning the app structure with business intent, functional scope, and architectural decisions.

Use the current `README.md` for developer onboarding and this `BUSINESS_SYSTEM_ANALYSIS.md` for product and systems planning.
