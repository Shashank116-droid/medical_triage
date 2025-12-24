# Medical Triage App

A Flutter application for AI-powered clinical triage and recommendations. This app demonstrates pixel-perfect UI implementation, clean architecture, and mock API integration.

## Setup Instructions

Prerequisites: Flutter SDK installed.

1.  **Clone/Open the repository**
2.  **Install Dependencies**
    ```bash
    flutter pub get
    ```
3.  **Generate Code** (Critical Step)
    This project uses code generation for JSON parsing and API client creation. You **must** run this command before running the app:
    ```bash
    flutter pub run build_runner build --delete-conflicting-outputs
    ```
4.  **Run the App**
    ```bash
    flutter run
    ```

## Architecture Overview

The project follows a **Clean Architecture** pattern, ensuring separation of concerns and scalability:

### 1. Data Layer (`lib/data`)
*   **API**: Implemented using **Retrofit** and **Dio**.
*   **Mocking**: A custom `MockInterceptor` intercepts API calls to serve local data from `assets/test_response.json`, simulating network latency and success/error states suitable for development and testing.
*   **Models**: Strongly-typed data models (`TriageResponse`, `DifferentialDiagnosis`) are generated using `json_serializable`.
*   **Repository**: `TriageRepository` abstracts the data fetching logic, providing a clean API for the application layer.

### 2. Provider Layer (`lib/provider`)
*   **State Management**: Utilizes the **Provider** package (`ChangeNotifier`).
*   **TriageProvider**: Handles business logic and UI state (Loading, Data, Error). It exposes the `TriageResponse` to the UI and manages the fetching process.

### 3. UI Layer (`lib/ui`)
*   **Components**: The UI is decomposed into small, reusable widgets (`LikelyCauseTile`, `PromptCard`, `StatusHeader`, `ActionButtons`) located in `lib/ui/widgets`.
*   **Theming**: Colors are centralized in `TriageColors` (`lib/ui/theme`) to ensure consistency with the design guidelines.
*   **Responsiveness**: Layouts rely on `Expanded` and `Flexible` widgets to adapt to various screen sizes.

## Assumptions & Design Decisions

*   **Mock Data**: In the absence of a live backend, the app assumes the data contract defined in the provided `test_response.json`.
*   **UI Parsing**: Markdown symbols (like `**`) in the raw text are explicitly stripped in the UI code to present clean text to the user, assuming the backend might send raw markdown.
*   **Risk Levels**: The app assumes three specific risk levels (`HIGH`, `MED`, `LOW`) and maps them to distinct color palettes (Red, Yellow, Green) hardcoded in the theme.
*   **Scope**: The primary focus was on "pixel-perfect" UI reproduction and architecture setup. Button actions ("Stop", "Add Report") are placeholders.
