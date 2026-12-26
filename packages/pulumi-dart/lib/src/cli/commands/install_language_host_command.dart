import 'package:artisanal/args.dart';
import 'package:artisanal/artisanal.dart' show TaskResult;

import 'install_language_host_service.dart';

/// `install-language-host` command.
///
/// With no [installer] supplied it constructs one wired to this command's
/// IO (log lines and task spinner); tests supply a pre-built installer.
final class InstallLanguageHostCommand extends Command<int> {
  InstallLanguageHostCommand([this._installer]) {
    argParser
      ..addOption(
        'version',
        help: 'Language host release tag to install (for example, v3.2.0).',
      )
      ..addOption(
        'install-dir',
        help: 'Directory to install pulumi-language-dart into.',
      )
      ..addOption('repo', help: 'GitHub owner/repo hosting the installer.')
      ..addOption(
        'ref',
        help: 'Git ref to download the installer script from.',
      );
  }

  final LanguageHostInstaller? _installer;

  @override
  String get name => 'install-language-host';

  @override
  String get description => 'Install the pulumi-language-dart language host.';

  @override
  Future<int> run() async {
    final installer =
        _installer ??
        LanguageHostInstaller(
          log: io.writeln,
          runTask: (label, action) async {
            await io.task(
              label,
              run: () async {
                await action();
                return TaskResult.success;
              },
            );
          },
        );
    return installer.install(
      version: option('version') as String?,
      installDir: option('install-dir') as String?,
      repo: option('repo') as String?,
      ref: option('ref') as String?,
    );
  }
}
