---
name: pulumi-dart-build-local-builds
description: Use when adding local Dart compilation or Flutter builds to a Pulumi stack with pulumi_dart_build or diagnosing artifact rebuilds.
---

# Build Dart and Flutter artifacts with Pulumi

Choose the target for the consumer. This executable example expects
`app/bin/server.dart` and builds for the local platform. Set `targetOs`
and `targetArch` when the runtime differs and the compiler supports it.

```dart
import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_dart_build/pulumi_dart_build.dart' as dart_build;

class ServerExeStack extends pulumi.Stack {
  ServerExeStack() {
    final server = dart_build.DartBuildBuilder('server')
        .executable(
          entryPoint: 'bin/server.dart',
        )
        .workingDirectory('./app')
        .define('GREETING', 'hello from DartBuild')
        .build();

    registerOutputs({
      'outputPath': server.outputPath,
      'stdout': server.stdout,
      'stderr': server.stderr,
    });
  }
}

Future<void> main() => pulumi.Deployment.runOrThrow(ServerExeStack.new);
```

- Use `DartBuildTarget.flutterWeb` for a Flutter site. Resolve entry
  points relative to the build working directory.
- Pass `server.archive` to consuming resources to retain the dependency.
  The static `outputPath` alone does not indicate that the build has run.
- Builds run via a local command using POSIX shell. Check the runner's
  toolchain and specify a compatible interpreter on Windows.
- Defines appear in the generated script and state. Keep credentials out
  of defines and compiled assets. For stale artifacts, check the source
  digest inputs and add an explicit trigger for external build inputs.
