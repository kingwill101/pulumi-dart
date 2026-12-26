import 'dart:io';

import 'package:pulumi/src/cli/pulumi_dart_runner.dart';

Future<void> main(List<String> args) async {
  final runner = createPulumiDartRunner(out: stdout, err: stderr);
  try {
    exitCode = await runner.run(args) ?? 0;
  } catch (error) {
    runner.io.error(error);
    exitCode = 1;
  }
}
