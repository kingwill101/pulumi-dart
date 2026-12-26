import 'package:artisanal/args.dart';

import 'commands/install_language_host_command.dart';
import 'commands/install_language_host_service.dart';

/// Creates the `pulumi-dart` command runner.
///
/// [installer] is the test seam for the install command; production
/// callers omit it. When [out]/[err] are supplied (tests, captured output),
/// ANSI styling is disabled and the runner does not touch the process exit
/// code — the caller owns it via the return value of `runner.run(...)`.
CommandRunner<int> createPulumiDartRunner({
  LanguageHostInstaller? installer,
  StringSink? out,
  StringSink? err,
}) {
  late final CommandRunner<int> runner;
  runner = CommandRunner<int>(
    'pulumi-dart',
    'Pulumi Dart utility CLI',
    // Preserve the pre-Artisanal exit code for usage errors.
    usageExitCode: 2,
    ansi: out == null && err == null ? null : false,
    out: out == null ? null : (line) => out.writeln(line),
    err: err == null ? null : (line) => err.writeln(line),
    outRaw: out == null ? null : (text) => out.write(text),
    errRaw: err == null ? null : (text) => err.write(text),
    setExitCode: out == null && err == null ? null : (_) {},
    unknownCommandFallback: (args) {
      runner.writeErr('Unknown command: ${args.first}');
      runner.printUsage();
      return 2;
    },
  )..addCommand(InstallLanguageHostCommand(installer));
  return runner;
}
