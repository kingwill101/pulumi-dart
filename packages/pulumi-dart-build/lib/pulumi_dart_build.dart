/// Typed local Dart and Flutter builds as Pulumi components.
///
/// [DartBuild] runs the standard local toolchains — `dart compile`,
/// `dart build cli`, `flutter build web`, and `flutter build bundle` —
/// as a `command:local:Command` child, rebuilds when the source digest
/// changes, and exposes the output as a Pulumi archive.
///
/// ## Typical usage
/// ```dart
/// import 'package:pulumi/pulumi.dart' as pulumi;
/// import 'package:pulumi_dart_build/pulumi_dart_build.dart' as dart_build;
///
/// class AppStack extends pulumi.Stack {
///   AppStack() {
///     final server = dart_build.DartBuild(
///       'server',
///       args: dart_build.DartBuildArgs(
///         workingDirectory: './backend',
///         target: dart_build.DartBuildTarget.executable(
///           entryPoint: 'bin/server.dart',
///         ),
///       ),
///     );
///     registerOutputs({'archive': server.archive});
///   }
/// }
///
/// Future<void> main() =>
///     pulumi.Deployment.runOrThrow(() => AppStack());
/// ```
///
/// [DartBuildArchive] is the archive-forcing convenience component over
/// [DartBuild] in this same barrel.
library;

export 'src/archive.dart';
export 'src/args.dart';
export 'src/build.dart';
export 'src/builder.dart';
export 'src/executable.dart';
export 'src/pre_steps.dart';
export 'src/script.dart';
export 'src/source_digest.dart';
export 'src/target.dart';
