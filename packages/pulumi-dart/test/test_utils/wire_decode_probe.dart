import 'dart:io';

import 'package:protobuf/well_known_types/google/protobuf/struct.pb.dart';
import 'package:pulumi/src/asset_archive.dart';
import 'package:pulumi/src/deserializer.dart';
import 'package:pulumi/src/output.dart';
import 'package:pulumi/src/resource/custom_resource.dart';
import 'package:pulumi/src/resource/dependency_resource.dart';
import 'package:pulumi/src/resource/provider_resource.dart';

// This runs as a standalone program with assertions disabled in CI.
void check(bool condition, String message) {
  if (!condition) throw StateError(message);
}

/// Decodes properties independently marshaled by the upstream Go SDK.
Future<void> main(List<String> args) async {
  final fields = Struct.fromBuffer(await File(args.single).readAsBytes())
      .fields;
  OutputData<dynamic> read(String key) =>
      Deserializer.deserialize(fields[key]!);

  final component = read('component').value as DependencyResource;
  final owner = await component.urn.getValue();
  check(
    owner == 'urn:pulumi:dev::proj::pkg:index:Component::owner',
    'component URN',
  );
  final known = read('known').value as CustomResource;
  check(await known.id.getValue() == 'item-id', 'known custom ID');
  final preview = read('preview').value as CustomResource;
  final provider = read('provider').value as ProviderResource;
  for (final resource in [preview, provider]) {
    final id = await resource.id.getData();
    check(
      !id.isKnown && id.value == null,
      'expected unknown ID for ${resource.getResourceType()}',
    );
  }
  check(
    (read('asset').value as StringAsset).content == 'example',
    'asset text',
  );
  final secret = read('secret');
  check(
    secret.isKnown && secret.isSecret && secret.value == 'example',
    'secret value',
  );
  final partial = read('partial');
  check(
    !partial.isKnown &&
        switch (partial.value) {
          [null, 2] => true,
          _ => false,
        },
    'partial list',
  );
  final output = await (read('output').value as Output).getData();
  check(!output.isKnown && output.isSecret, 'unknown secret output');
  check(
    await output.resources.single.urn.getValue() == owner,
    'output dependency',
  );
}
