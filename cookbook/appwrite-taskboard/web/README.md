# Appwrite Taskboard Web (Jaspr)

Jaspr frontend for the Appwrite taskboard example. The home page is a
sign-in form: it creates an Appwrite email/password session, mints a JWT,
and verifies it against the taskboard server's `GET /api/me`.

## Run

```bash
dart pub get
jaspr serve --dart-define=APPWRITE_PROJECT_ID=<your-project-id>
# open http://localhost:8080
```

Optional build-time defines:

- `APPWRITE_ENDPOINT` (default `https://cloud.appwrite.io/v1`)
- `TASKBOARD_SERVER_URL` (default `http://127.0.0.1:8080`)

For the Appwrite session to be accepted from the browser, register your
dev origin (e.g. `http://localhost:8080`) as a web platform in the
Appwrite project (the `infra/` stack registers `localhost`).

## Production build

```bash
jaspr build --dart-define=APPWRITE_PROJECT_ID=<your-project-id>
```

Auth uses `dart_appwrite` (see `lib/appwrite_auth.dart`), the pure-Dart
Appwrite SDK — the Flutter-coupled `appwrite` package cannot compile
into a Jaspr bundle.
