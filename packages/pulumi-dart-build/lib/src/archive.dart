import 'package:pulumi/pulumi.dart' as pulumi;

import 'args.dart';
import 'build.dart';

/// Builds a target and exposes the output as a Pulumi archive asset.
///
/// Convenience component over [DartBuild] that forces
/// `DartBuildArgs.archive` on, for consumers that hand the archive to
/// another resource (an object upload, a function package, …). For
/// in-place builds use [DartBuild] directly.
///
/// ```dart
/// final archive = DartBuildArchive(
///   'server',
///   args: DartBuildArgs(
///     target: DartBuildTarget.executable(entryPoint: 'bin/server.dart'),
///   ),
/// );
/// ```
class DartBuildArchive extends pulumi.ComponentResource {
  /// Pulumi archive asset containing the build output tree.
  late final pulumi.Output<dynamic> archive;

  /// Individual assets from `DartBuildArgs.assetPaths`, when configured.
  late final pulumi.Output<Map<String, dynamic>?> assets;

  /// Standard output from the underlying local build command.
  late final pulumi.Output<String> stdout;

  /// Standard error from the underlying local build command.
  late final pulumi.Output<String> stderr;

  /// Build output path, relative to the working directory unless absolute.
  late final pulumi.Output<String> outputPath;

  DartBuildArchive(
    String name, {
    required DartBuildArgs args,
    pulumi.ComponentResourceOptions? options,
  }) : super(
         'dart:build:DartBuildArchive',
         name,
         const {},
         options ?? pulumi.ComponentResourceOptions(),
       ) {
    final build = DartBuild(
      '$name-build',
      args: args.copyWith(archive: true),
      options: pulumi.ComponentResourceOptions(parent: this),
    );

    archive = build.archive;
    assets = build.assets;
    stdout = build.stdout;
    stderr = build.stderr;
    outputPath = build.outputPath;

    registerOutputs({
      'archive': archive,
      'assets': assets,
      'stdout': stdout,
      'stderr': stderr,
      'outputPath': outputPath,
    });
  }
}
