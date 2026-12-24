import 'dart:io';

import 'package:repodoc/src/commands/packages/sdk_process.dart';
import 'package:test/test.dart';

void main() {
  group('SDK generation process', () {
    late Directory root;
    late File tool;
    late Directory output;
    setUp(() async {
      root = await Directory.systemTemp.createTemp('repodoc-sdk-test-');
      output = Directory('${root.path}/output');
      tool = File('${root.path}/fake-pulumi');
      await tool.writeAsString(r'''#!/bin/sh
set -eu
echo "$PULUMI_HOME" >> runs
mkdir -p "$7"
if [ "$PULUMI_HOME" = original ]; then
  touch "$7/stale"
  echo "$ERROR" >&2
  exit 1
fi
case "$PULUMI_BACKEND_URL" in file://*) ;; *) exit 2 ;; esac
touch "$7/fresh"
''');
      await Process.run('chmod', ['+x', tool.path]);
    });
    tearDown(() => root.delete(recursive: true));

    Future<int> run(String error) => generateDartSdk(
      executable: tool.path,
      schema: 'schema.json',
      root: root,
      output: output,
      environment: {'PULUMI_HOME': 'original', 'ERROR': error},
    );
    test(
      'isolates a mismatched cache and replaces only staging output',
      () async {
        expect(
          await run(
            'loader returned aws@7.38.0; requested aws@7.43.0 (entries: ...)',
          ),
          0,
        );
        final homes = await File('${root.path}/runs').readAsLines();
        expect(homes, hasLength(2));
        expect(homes.first, 'original');
        expect(homes.last, isNot('original'));
        expect(Directory(homes.last).existsSync(), isFalse);
        expect(File('${output.path}/fresh').existsSync(), isTrue);
        expect(File('${output.path}/stale').existsSync(), isFalse);
      },
    );
    test('does not retry unrelated binding errors', () async {
      expect(
        await run('loader returned aws@7.38.0; requested azure@7.43.0'),
        1,
      );
      expect(await File('${root.path}/runs').readAsLines(), ['original']);
    });
  }, skip: Platform.isWindows ? 'Uses a POSIX test executable' : false);
}
