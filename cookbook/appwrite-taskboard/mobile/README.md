# Appwrite Taskboard Mobile (Flutter)

Flutter shell for the Appwrite taskboard example. It shares models,
config, and the `AuthGateway` contract with the Jaspr web shell via
`packages/shared`, and implements sign-in with the Appwrite Flutter SDK.

## Run

```bash
flutter pub get
flutter run --dart-define=APPWRITE_PROJECT_ID=<your-project-id>
```

Optional defines:

- `APPWRITE_ENDPOINT` (default `https://cloud.appwrite.io/v1`)
- `TASKBOARD_SERVER_URL` (default `http://127.0.0.1:8080`; use
  `http://10.0.2.2:8080` on the Android emulator)

Android package name / iOS bundle ID platforms can be registered in the
Appwrite project (`ProjectPlatform` resources in `../infra`) when you
distribute real builds.
