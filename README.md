# Number Identifier App (Flutter + GetX + Firebase)

A professional Flutter application for identifying phone numbers using a secure, hashed database.

## Features

- **Privacy First**: Phone numbers are SHA-256 hashed before upload. No raw numbers are stored.
- **Cross-Platform**: Android & iOS support.
- **State Management**: Built with GetX for robust state management and routing.
- **Localization**: Full Arabic & English support (RTL/LTR).
- **Firebase Integration**:
  - Anonymous Authentication.
  - Firestore for storing hashed contacts.
  - Batch uploads for performance.
- **UI/UX**:
  - Material 3 Design.
  - Dark/Light Mode.
  - Onboarding & Splash screens.

## Getting Started

### Prerequisites

- Flutter SDK (Latest Stable)
- Firebase Account

### Setup

1.  **Clone the repository**:
    ```bash
    git clone <repo_url>
    cd phone_number
    ```

2.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Firebase Configuration**:
    - Go to [Firebase Console](https://console.firebase.google.com/).
    - Create a new project.
    - Enable **Authentication** -> **Anonymous**.
    - Enable **Firestore Database**.
    - Create a collection named `hashed_contacts`.
    - **Android**: Download `google-services.json` and place it in `android/app/`.
    - **iOS**: Download `GoogleService-Info.plist` and place it in `ios/Runner/`.

4.  **Run the App**:
    ```bash
    flutter run
    ```

## Architecture

- **/lib/app/controllers**: GetX Controllers (Logic).
- **/lib/app/services**: Core services (Firebase, Hashing, Contacts).
- **/lib/app/ui**: Screens and Widgets.
- **/lib/app/routes**: Navigation setup.
- **/lib/app/localization**: Translation files.

## Privacy Policy

The app includes a privacy policy asset in `assets/privacy_policy.html`.

## Security

- **Hashing**: `SHA-256` is used to anonymize phone numbers.
- **Normalization**: Numbers are normalized to remove non-digits before hashing.
