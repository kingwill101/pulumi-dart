import 'dart:convert';
import 'dart:io';

import 'package:repodoc/src/commands/packages/schema_normalization.dart';
import 'package:test/test.dart';

void main() {
  test(
    'relaxes only configured required properties without changing source',
    () {
      final directory = Directory.systemTemp.createTempSync('repodoc-schema-');
      addTearDown(() => directory.deleteSync(recursive: true));
      final source = File('${directory.path}/source.json')
        ..writeAsStringSync(
          jsonEncode({
            'types': {
              'example:index:Recursive': {
                'properties': {
                  'child': {'\$ref': '#/types/example:index:Recursive'},
                  'name': {'type': 'string'},
                },
                'required': ['child', 'name'],
              },
            },
          }),
        );
      final original = source.readAsStringSync();
      final destination = File('${directory.path}/normalized.json');

      writeNormalizedSchema(
        source: source,
        destination: destination,
        requiredPropertyRelaxations: {
          'example:index:Recursive': ['child'],
        },
      );

      expect(source.readAsStringSync(), original);
      final normalized = jsonDecode(destination.readAsStringSync());
      expect(normalized['types']['example:index:Recursive']['required'], [
        'name',
      ]);
    },
  );

  test('injects pluginDownloadURL without changing source', () {
    final directory = Directory.systemTemp.createTempSync('repodoc-schema-');
    addTearDown(() => directory.deleteSync(recursive: true));
    final source = File('${directory.path}/source.json')
      ..writeAsStringSync(jsonEncode({'name': 'archive', 'types': {}}));
    final original = source.readAsStringSync();
    final destination = File('${directory.path}/normalized.json');

    writeNormalizedSchema(
      source: source,
      destination: destination,
      pluginDownloadURL: 'github://api.github.com/pulumi/pulumi-archive',
    );

    expect(source.readAsStringSync(), original);
    final normalized = jsonDecode(destination.readAsStringSync());
    expect(
      normalized['pluginDownloadURL'],
      'github://api.github.com/pulumi/pulumi-archive',
    );
    expect(normalized['name'], 'archive');
  });

  test('injects version only when the schema has none', () {
    final directory = Directory.systemTemp.createTempSync('repodoc-schema-');
    addTearDown(() => directory.deleteSync(recursive: true));

    final versionless = File('${directory.path}/versionless.json')
      ..writeAsStringSync(jsonEncode({'name': 'appwrite', 'types': {}}));
    final normalizedVersionless = File('${directory.path}/n1.json');
    writeNormalizedSchema(
      source: versionless,
      destination: normalizedVersionless,
      version: '2.9.2',
    );
    expect(
      jsonDecode(normalizedVersionless.readAsStringSync())['version'],
      '2.9.2',
    );

    final versioned = File('${directory.path}/versioned.json')
      ..writeAsStringSync(
        jsonEncode({'name': 'archive', 'version': '0.5.5', 'types': {}}),
      );
    final normalizedVersioned = File('${directory.path}/n2.json');
    writeNormalizedSchema(
      source: versioned,
      destination: normalizedVersioned,
      version: '9.9.9',
    );
    expect(
      jsonDecode(normalizedVersioned.readAsStringSync())['version'],
      '0.5.5',
    );
  });

  test('rejects stale relaxation configuration', () {
    final directory = Directory.systemTemp.createTempSync('repodoc-schema-');
    addTearDown(() => directory.deleteSync(recursive: true));
    final source = File('${directory.path}/source.json')
      ..writeAsStringSync(
        jsonEncode({
          'types': {
            'example:index:Value': {
              'properties': {
                'name': {'type': 'string'},
              },
              'required': ['name'],
            },
          },
        }),
      );

    expect(
      () => writeNormalizedSchema(
        source: source,
        destination: File('${directory.path}/normalized.json'),
        requiredPropertyRelaxations: {
          'example:index:Value': ['missing'],
        },
      ),
      throwsFormatException,
    );
  });
}
