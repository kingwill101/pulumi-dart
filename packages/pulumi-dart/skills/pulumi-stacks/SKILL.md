---
name: pulumi-stacks
description: Use when creating or modifying Dart infrastructure with package:pulumi, including stack entry points, configuration, provider resources, and outputs.
---

# Write a Pulumi stack in Dart

Look for `Pulumi.yaml` with `runtime: dart` and follow the existing entry
point. For a new program, put this in `bin/main.dart` after adding `pulumi`.
The Pulumi CLI also needs `pulumi-language-dart` on PATH.

```dart
import 'package:pulumi/pulumi.dart';

class MyStack extends Stack {
  MyStack() {
    final config = Config();
    final name = config.get('name') ?? 'world';
    registerOutputs({'message': Output.create<Object?>('hello-$name')});
  }
}

Future<void> main() async {
  await Deployment.runOrThrow(() => MyStack());
}
```

- Read project settings with `Config()`. Use `require` for required values
  and `isSecret(key)` to check whether a setting is marked secret.
  Keep credentials out of logs and plain stack outputs.
- Search pub.dev for `pulumi_<provider>` first, then GitHub if unpublished.
  Inspect the installed SDK's exports, argument types and resource tokens.
  Use `.new(...)` for inferred args and `.fromValue(...)` for literal inputs.
- Pass resource outputs directly to compatible inputs. Use `apply` to
  transform a value. Declare resources outside callbacks so previews can
  register them even when values are unknown.
- Preserve logical names and parent relationships when refactoring.
  Run `dart analyze` and check `pulumi preview` on the intended stack for
  unexpected replacements before applying changes.
