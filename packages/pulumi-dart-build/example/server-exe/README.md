# DartBuild: server executable

Builds `app/bin/server.dart` into a Linux x64 executable with
`dart compile exe` as part of a Pulumi deployment. The build runs locally;
no cloud resources are created, so this example works with a local backend
and needs no cloud credentials (but does need the Dart language host — see
the [quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)).

## Run

```bash
pulumi login --local
pulumi stack init dev
dart pub get
pulumi up
pulumi stack output stdout  # the build log (compilation happens locally)
file app/build_deploy/bin/server  # a Linux x64 binary (run it on Linux)
pulumi destroy
pulumi stack rm dev
```

Notes:

- The stack uses `DartBuildBuilder`; `DartBuild` + `DartBuildArgs` is
  equivalent.
- Re-running `pulumi up` is a no-op until a file under `app/` (or a
  trigger) changes — then the build re-runs automatically.
- `app/build_deploy/bin/server` and `app/build_deploy.tar.gz` are build
  outputs and can be deleted freely.
