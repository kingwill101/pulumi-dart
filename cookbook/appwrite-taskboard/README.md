# Appwrite Taskboard (full-stack Dart)

A task board built on Appwrite with a completely Dart stack:

- **Appwrite** provides the backend services: Auth, TablesDB, and Storage.
- **Routed** is the trusted server: it verifies Appwrite JWTs behind
  auth middleware + a guard on the `/api` route group, and exposes
  `GET /api/me` plus task CRUD at `/api/tasks` (health at `GET /health`).
  An OpenAPI 3.1 document with request/response examples is generated
  automatically from the annotated routes and served at `GET /openapi.json`.
- **Jaspr** is the web frontend.
- **Flutter** is the mobile frontend, sharing the models, config, and auth
  contracts in `packages/shared` with the web shell.
- **Pulumi Dart + `pulumi_appwrite`** provisions the Appwrite project and
  its resources (auth methods, platform, bucket, database, table, columns).

The demo: sign in with the same account on web and mobile, then create,
complete, and delete tasks that sync across both shells. Tasks live in
the Pulumi-provisioned TablesDB `tasks` table with row security (owner-only
row permissions); the server performs every operation with the caller's
JWT, so one user's tasks are never visible to another.

```
┌─────────────────────────────┐      ┌──────────────────────────────┐
│ web/ (Jaspr, browser)       │      │ mobile/ (Flutter)            │
│ shared AuthGateway (REST)   │      │ shared AuthGateway (SDK)     │
└──────────────┬──────────────┘      └──────────────┬───────────────┘
               │ email/password session + JWT       │
               └──────────────┬─────────────────────┘
                              ▼
                    ┌───────────────────┐        ┌──────────────────┐
                    │ Appwrite          │◄──JWT──│ server/ (Routed) │
                    │ Auth/TablesDB/    │ verify │ /health, /api/me │
                    │ Storage           │        └──────────────────┘
                    └───────────────────┘
                              ▲
                    ┌───────────────────┐
                    │ infra/ (Pulumi)   │  provisions everything above
                    └───────────────────┘
```

## Layout

| Path               | Package                     | Role                                                                 |
| ------------------ | --------------------------- | -------------------------------------------------------------------- |
| `packages/shared`  | `appwrite_taskboard_shared` | Pure-Dart models, config, `AuthGateway` contract, `TaskboardApi`   |
| `server`           | `appwrite_taskboard_server` | Routed API (dart:io transport); JWT verification                      |
| `web`              | `appwrite_taskboard_web`    | Jaspr app (server mode, single-page routing) with the login form   |
| `mobile`           | `appwrite_taskboard_mobile` | Flutter app with the same login flow                               |
| `infra`            | `appwrite_taskboard_infra`  | Pulumi stack provisioning the Appwrite project and resources       |

`packages/shared` and `server` form a pub workspace at this directory's
root. `infra` stands alone (its Pulumi `analyzer` pin conflicts with
Routed's under workspace unification), as do `web` and `mobile` (own
toolchains).

## Auth flow

1. The shell signs in directly against Appwrite
   (`POST /account/sessions`) via the shared `AuthGateway` contract.
2. It mints a short-lived JWT (`POST /account/jwts`).
3. It calls the server's `GET /api/me` with `Authorization: Bearer <jwt>`.
4. The server resolves the JWT against Appwrite (`GET /account` with the
   JWT header) and returns the user profile, or 401. The `/api` routes sit
   in a Routed route group gated by that auth middleware plus a
   `guardMiddleware` authenticated guard; task requests are validated and bound
   with `routed_validation`'s `ctx.validate`/`ctx.bind` helpers.
5. The shell exchanges the JWT for a Routed session (`POST /api/session`):
   the server verifies it once, then `SessionAuth` owns the login state in
   an encrypted session cookie, so a page refresh stays signed in (the
   guard accepts the session principal or a Bearer JWT). Task CRUD
   (`/api/tasks`) goes through the shared `TaskboardApi`; the server acts
   on TablesDB with its own API key and enforces ownership by user ID.

The Appwrite API key never reaches clients — only the endpoint, project
ID, and the short-lived session JWT cross the wire. SDK split: the server
and web shells use `dart_appwrite` (pure Dart — compiles on the VM and
into Jaspr's JS bundle), while the Flutter shell uses the `appwrite`
Flutter package.

## Prerequisites

- FVM with stable Dart (`fvm use stable` or add `~/fvm/versions/stable/bin`
  to PATH) and Flutter (`fvm use` for the pinned Flutter).
- Jaspr CLI for web: `dart pub global activate jaspr_cli`.
- Pulumi CLI with the Dart language host and `pulumi_appwrite` plugin
  (downloaded automatically via the schema's `pluginDownloadURL`) for
  `infra/`.

## Run

The Appwrite project itself is created ahead of time in the Console —
Pulumi does not manage it (that would need an organization key, which
this example deliberately avoids; Appwrite also only mints a project's
first API key in the Console). A single `pulumi up` then provisions
everything inside the project and seeds the demo login.

### 1. Create the project + API key in the Console (one time)

1. Create a project in your Appwrite organization (any name/region).
2. In the project, open **Settings → API Keys → Create API key** and
   select the scopes this example needs (Auth, Databases, Functions,
   Storage, Sites, Project — see the
   [scopes table](https://appwrite.io/docs/advanced/platform/api-keys#scopes)).
3. Save the secret (`standard_…`, shown once) in your password manager —
   e.g. 1Password item `Appwrite taskboard`, field `credential`
   (`op://Personal/Appwrite taskboard/credential`).

### 2. Configure the stack (all secrets ahead of time)

```bash
cd infra
pulumi stack init dev   # if this is a new stack
pulumi config set taskboard:projectId <project-id>
pulumi config set appwrite:projectId <project-id>
pulumi config set --secret appwrite:apiKey "$(op read 'op://Personal/Appwrite taskboard/credential')"
pulumi config set --secret taskboard:appKey "$(openssl rand -base64 32)"
pulumi config set --secret taskboard:demoPassword <choose-a-demo-password>
# optional: pulumi config set taskboard:demoEmail you@example.com
```

### 3. Launch

```bash
./record-launch.sh   # refreshes the key from 1Password, then: pulumi up
```

…or just `pulumi up` yourself. Either way you get auth methods,
platforms, bucket, database/table/columns + index, project variables,
seeded demo user and sample tasks, and the three sites + deployments.

**Organization mode (alternative).** If you would rather have Pulumi
manage the project itself, use an organization key instead (created in
the Console under **Settings → Partners → Partners keys** with
`projects.read/write` and `organization.keys.read/write` scopes). Set
`appwrite:organizationId`, `appwrite:organizationApiKey`, and
`appwrite:apiKey` (all three to the org key for phase 1), then run
`./record-launch-org.sh`: phase 1 creates only the project, the script
mints a project key via the Organization API, switches `appwrite:apiKey`
to it, and phase 2 creates the rest. (Step 1's manual project creation
is skipped in this mode.)

Sign in with the seeded demo account (`taskboard:demoEmail`, default
`demo@example.com`, password = your `taskboard:demoPassword` secret).
Pulumi creates it as an `AuthUser` resource with a write-only password —
no hand-created accounts, and nothing credential-shaped in the client
code.

Verified against a live `appwrite-taskboard` project (region `fra`):
all resources created, preview is a stable no-diff, and the server
verifies JWTs from the new project end to end.

Start the server:

```bash
cd server
export APPWRITE_PROJECT_ID=<project-id>
export APPWRITE_DATABASE_ID=<database-id>  # pulumi stack output (infra/)
export APPWRITE_TABLE_ID=<table-id>        # pulumi stack output (infra/)
export APPWRITE_API_KEY=<project-api-key>  # server-side store credential
export APP_KEY=<taskboard:appKey>          # session-cookie protection key
dart run bin/app.dart # listens on http://127.0.0.1:8080
```

Start the web frontend (development server):

```bash
cd web
jaspr serve --dart-define=APPWRITE_PROJECT_ID=<project-id>
# open http://localhost:8080
```

Start mobile:

```bash
cd mobile
flutter run --dart-define=APPWRITE_PROJECT_ID=<project-id>
# Android emulator: add --dart-define=TASKBOARD_SERVER_URL=http://10.0.2.2:8080
```

## Test

```bash
cd packages/shared && dart test
cd server && dart test            # server_testing + routed_testing + assertable_json
cd ../mobile && flutter test
```

Server tests cover `/health`, the `/api/me` authorization matrix (missing
token, bad token, valid token), CORS preflight, and the gated `/api/tasks`
CRUD flow through routed_testing's `TestClient` with `assertable_json`
assertions on the response bodies; remote-boundary types are mocked with
mocktail (`test/support/fakes.dart`). `test/property_test.dart` adds
property-based tests (`package:property_testing`, seeded/reproducible):
arbitrary tokens are always unauthorized, generated titles round-trip
through create/list, whitespace titles and non-boolean `completed` values
are always rejected, allowed/disallowed CORS origins behave consistently,
and the typed `objectId` route param matches only 20-hex IDs.
`test/stateful_test.dart` runs model-based command sequences (create /
toggle / delete / invalid-create) against a fresh engine per sequence,
and `test/chaos_test.dart` feeds chaotic titles/IDs plus a randomly
failing store (`ChaosTaskStore`) asserting requests never crash and state
only reflects successful operations. The shared package similarly
property-tests `Task`/`UserProfile` JSON round-trips.
