# Blue Prescience App

A Flutter application prototype for a school finance advisory platform. The app is structured using MVVM with `provider`, and it currently targets a dashboard-centric UI with navigation for financial reporting, compliance, consulting, documents, assets, variance, remedial actions, and notifications.

## Overview

This project is designed to showcase a modern Flutter app architecture with:

- a centralized `MaterialApp` router in `lib/app.dart`
- provider-based dependency injection and view models
- reusable widget components for dashboard sections
- a styled app bar with responsive navigation
- placeholder content pages for marketing/navigation items

## Architecture

### Entry point

- `lib/main.dart` — app bootstrap `runApp(const MyApp())`
- `lib/app.dart` — app shell and route definitions

### Core modules

- `lib/core/theme/app_theme.dart` — global colors and theme configuration
- `lib/core/constants/app_colors.dart` — branded color palette
- `lib/core/providers/provider_setup.dart` — dependency graph and provider registration

### Data & Services

The app currently uses placeholders and fake backend wiring to simulate a data layer.

- `lib/data/services/` — service classes like `ApiService`, `FinancialService`, `AuditService`, `AIConsultingService`, `DocumentService`, `AssetService`, `VarianceService`, `RemedialService`, `NotificationService`
- `lib/data/repositories/` — repository wrappers for access and persistence
- `lib/data/local/local_storage.dart` — local storage abstraction used by auth repository

### State management

- `provider` is used to register services, repositories, and view models
- `ChangeNotifierProvider` is used for screen view models like `DashboardViewModel`, `AuditViewModel`, `ConsultingViewModel`, etc.

### Viewmodels

- `lib/viewmodels/dashboard/dashboard_viewmodel.dart`
- `lib/viewmodels/audit/audit_viewmodel.dart`
- `lib/viewmodels/consulting/consulting_viewmodel.dart`
- `lib/viewmodels/financial/financial_viewmodel.dart`
- `lib/viewmodels/compliance/compliance_viewmodel.dart`
- `lib/viewmodels/support/support_viewmodel.dart`
- `lib/viewmodels/source_documents/source_documents_viewmodel.dart`
- `lib/viewmodels/assets/assets_viewmodel.dart`
- `lib/viewmodels/variance/variance_viewmodel.dart`
- `lib/viewmodels/remedial/remedial_viewmodel.dart`
- `lib/viewmodels/notifications/notifications_viewmodel.dart`

## Screens & Routes

The main navigation is wired in `lib/app.dart`.

- `/` → `DashboardPage`
- `/financial` → `FinancialScreen`
- `/compliance` → `ComplianceScreen`
- `/support` → `SupportScreen`
- `/consulting` → `ConsultingScreen`
- `/documents` → `SourceDocumentsScreen`
- `/assets` → `AssetsRegistryScreen`
- `/variance` → `VarianceAnalysisScreen`
- `/remedial` → `RemedialActionScreen`
- `/notifications` → `NotificationsScreen`
- `/about` → `InfoPage(title: 'About Us', ...)`
- `/self_evaluation` → `InfoPage(title: 'Self Evaluation', ...)`
- `/services` → `InfoPage(title: 'Services', ...)`
- `/news` → `InfoPage(title: 'News', ...)`
- `/contact` → `InfoPage(title: 'Contact Us', ...)`

## Dashboard

The main dashboard is implemented in `lib/views/dashboard/dashboard_screen.dart` and includes:

- a hero section with featured service cards
- a “Who We Are” section
- quick navigation cards for core workflows

Reusable dashboard components are available in `lib/widgets/dashboard/`:

- `hero_feature_card.dart`
- `hero_banner_illustration.dart`
- `dashboard_info_card.dart`
- `navigation_card.dart`

Shared UI components live in `lib/shared/components/`:

- `app_bar_widget.dart`
- `section_header.dart`

## Theme & Styling

The app uses a branded color palette in `lib/core/constants/app_colors.dart` and applies consistent theming in `lib/core/theme/app_theme.dart`. The app bar is styled with a gradient background, rounded bottom corners, and responsive navigation controls.

## How to run

From the project root:

```bash
flutter pub get
flutter run
```

## Documentation & Change Log

- This project now tracks all notable changes in `DOCUMENTS.md`.
- Add new UI, routing, or asset work to the change log with a date and summary.

## Current TODOs

- Add core constants and theme
- Add validators util
- Add data models (`financial_report`, `source_document`, `audit_query`, `chat_message`)
- Add data services (`api`, `financial`, `audit`, `ai_consulting`)
- Add viewmodels (`dashboard`, `audit`, `consulting`)
- Add views (`dashboard screen`, `audit screen`)
- Add shared components and widgets
- Update provider setup to register new ViewModels

## Suggestions

- Add concrete page content for `/about`, `/services`, `/news`, `/contact`, and `/self_evaluation`
- Implement real API models, endpoints, and repository methods
- Add form validation to source document uploads and self-evaluation workflows
- Add unit and widget tests for view models and widget behavior
- Improve responsive layout for tablet and mobile widths
- Add onboarding or help screens for school finance workflows
- Replace placeholder services with actual backend integration and authentication
