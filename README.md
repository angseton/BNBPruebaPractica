# BNBPruebaPractica

A small SwiftUI onboarding flow built as a practical exercise: an "Información" step that collects and validates a few personal fields, gated behind a location-permission check, followed by an "Autenticación" step.

<p align="center">
  <em>Paso 1/6 · Información</em> &nbsp;→&nbsp; <em>Activa tu ubicación</em> &nbsp;→&nbsp; <em>Paso 2/6 · Autenticación</em>
</p>

## What it does

**Screen 1 — Información**
- Three fields, each with live input sanitization (invalid characters are stripped and length is capped as you type) and full validation on submit:
  - **Número de celular** — digits only, up to 8 characters.
  - **Número de carnet** — digits only, up to 10 characters.
  - **Complemento** — optional; if provided, must be exactly 2 alphanumeric characters (no special characters).
- Tapping **Siguiente** validates the form and then checks the device's location permission before continuing:
  - Already authorized → proceeds straight to the next step.
  - Not determined → shows a rationale sheet, then triggers the real system permission dialog.
  - Denied → offers to open the app's Settings page.

**Screen 2 — Autenticación**
- A short set of recommendations before a (mocked) biometric authentication step, reached only once the form and location gate both succeed.

## Architecture

SwiftUI + the [`Observation`](https://developer.apple.com/documentation/observation) framework, MVVM with a coordinator-style router, protocol-oriented boundaries between layers, and a small hand-rolled dependency container — no third-party frameworks.

```
BNBPruebaPractica/
├── Domain/                  Protocols + models — no UIKit/SwiftUI imports
│   ├── Validation/          FieldValidating protocol, RuleBasedFieldValidator
│   └── Location/            LocationPermissionServicing, SystemSettingsOpening
├── Data/                    Concrete implementations of the Domain protocols
│   └── Location/            CoreLocation-backed service, UIKit settings opener
├── Navigation/               Route enum + Router (NavigationStack-driven)
├── DI/                       AppContainer — manual constructor injection
├── Features/
│   ├── InfoForm/              ViewModel + View + location-permission sheet
│   └── AuthenticationIntro/   ViewModel + View
└── UI/Components/            Shared SwiftUI building blocks (step header, buttons, fields)
```

- **ViewModels** are `@Observable` and depend only on protocols (`FieldValidating`, `LocationPermissionServicing`, `Routing`), so they're fully unit-testable with mocks.
- **Router** wraps `NavigationPath` behind a `Routing` protocol — the same idea as a Coordinator's typed transitions, adapted to `NavigationStack`.
- **AppContainer** is the single place that wires concrete services into ViewModels; there's no DI framework or service locator.

## Requirements

- Xcode 16 or newer
- iOS 17+ (uses `@Observable`)

## Building & running

Open `BNBPruebaPractica.xcodeproj` in Xcode and run the `BNBPruebaPractica` scheme on a simulator or device.

## Tests

Unit tests (Swift Testing) cover the validation rules and the `InfoFormViewModel`'s decision logic — field validation, the location-permission gate in all its states, and the optional complemento field — using mock implementations of `Routing`, `LocationPermissionServicing`, and `SystemSettingsOpening`.

Run them from Xcode (`Cmd+U`) or via the command line:

```bash
xcodebuild test \
  -project BNBPruebaPractica.xcodeproj \
  -scheme BNBPruebaPractica \
  -destination 'platform=iOS Simulator,name=iPhone 17'
```

## Screenshots

| Step 1 | Step 2 |
|---|---|
| <img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-08-10 at 13 24 27" src="https://github.com/user-attachments/assets/2adf94b5-75b3-463d-8ee0-4fad00028d65" /> | <img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-08-10 at 13 24 29" src="https://github.com/user-attachments/assets/1d1a6114-b8ca-47ef-b4da-a605c705a6b2" /> |
