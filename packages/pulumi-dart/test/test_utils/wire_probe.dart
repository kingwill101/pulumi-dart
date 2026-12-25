import 'dart:io';

import 'package:pulumi/src/asset_archive.dart';
import 'package:pulumi/src/output.dart';
import 'package:pulumi/src/resource/dependency_resource.dart';
import 'package:pulumi/src/resource/provider_resource.dart';
import 'package:pulumi/src/struct_converter.dart';

/// Emits real protobuf messages for the Go SDK compatibility test.
Future<void> main(List<String> args) async {
  final directory = Directory(args.single);
  final component = DependencyResource(
    'urn:pulumi:dev::proj::pkg:index:Component::owner',
  );
  final preview = ProviderResource.reference(
    'aws',
    'urn:pulumi:dev::proj::pulumi:providers:aws::preview',
  );
  final properties = <String, dynamic>{
    'component': component,
    'preview': preview,
    'known': ProviderResource.reference(
      'aws',
      'urn:pulumi:dev::proj::pulumi:providers:aws::known',
      id: 'provider-id',
    ),
    'nested': [preview],
    'partial': [Output.createUnknown<int>(), 2],
    'asset': StringAsset('example'),
    'secret': Output.createSecret(Output.create('test')),
  };

  final messages = {
    'resource': await component.serializeProperties(properties),
    'rpc': await StructConverter.toStruct(properties),
    'partial': await StructConverter.toStruct(
      properties,
      collapseUnknownCollections: false,
    ),
  };
  for (final entry in messages.entries) {
    final file = File.fromUri(directory.uri.resolve('${entry.key}.pb'));
    await file.writeAsBytes(entry.value.writeToBuffer());
  }
}
