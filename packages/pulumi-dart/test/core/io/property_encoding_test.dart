import 'package:pulumi/src/asset_archive.dart';
import 'package:pulumi/src/constants.dart';
import 'package:pulumi/src/input.dart';
import 'package:pulumi/src/output.dart';
import 'package:pulumi/src/resource/dependency_resource.dart';
import 'package:pulumi/src/resource/provider_resource.dart';
import 'package:pulumi/src/struct_converter.dart';
import 'package:test/test.dart';

void main() {
  final owner = DependencyResource(
    'urn:pulumi:dev::project::pkg:index:Owner::owner',
  );

  test('shared values have identical protobuf bytes in both paths', () async {
    final properties = <String, dynamic>{
      'values': [null, false, 2, 4.5, Input.fromValue('text')],
      'nested': {1: Output.createSecret(Output.create('secret'))},
      'preview': [Output.createUnknown<int>()],
      'dependency': owner,
      'provider': ProviderResource.reference(
        'pkg',
        'urn:pulumi:dev::project::pulumi:providers:pkg::known',
        id: 'id',
      ),
    };
    final resource = await owner.serializeProperties(properties);
    final rpc = await StructConverter.toStruct(properties);
    expect(
      resource.fields['dependency']!.structValue.fields,
      isNot(contains(Constants.resourceIdName)),
    );
    expect(resource.writeToBuffer(), rpc.writeToBuffer());
  });

  test('nested preview references retain the caller’s ID policy', () async {
    final provider = ProviderResource.reference(
      'pkg',
      'urn:pulumi:dev::project::pulumi:providers:pkg::preview',
    );
    final properties = {
      'refs': [Input.fromValue(provider)],
    };
    final resource = await owner.serializeProperties(properties);
    final reference =
        resource.fields['refs']!.listValue.values.single.structValue;
    expect(reference.fields[Constants.resourceIdName]!.stringValue, isEmpty);
    expect(
      reference.fields[Constants.resourceUrnName]!.stringValue,
      await provider.urn.getValue(),
    );
    final rpc = await StructConverter.toStruct(properties);
    expect(rpc.fields['refs']!.stringValue, Constants.unknownArrayValue);
    final expanded = await StructConverter.toStruct(
      properties,
      collapseUnknownCollections: false,
    );
    final fields =
        expanded.fields['refs']!.listValue.values.single.structValue.fields;
    expect(
      fields[Constants.resourceIdName]!.stringValue,
      Constants.unknownValue,
    );
  });

  test('both paths preserve assets and nested archives', () async {
    final asset = FileAsset('example.txt');
    final properties = {
      'asset': Output.create(asset),
      'archive': AssetArchive({'nested': StringAsset('payload')}),
    };
    final resource = await owner.serializeProperties(properties);
    expect(
      resource
          .fields['archive']!
          .structValue
          .fields[Constants.specialSigKey]!
          .stringValue,
      Constants.specialArchiveSig,
    );
    final rpc = await StructConverter.toStruct(properties);
    expect(resource.writeToBuffer(), rpc.writeToBuffer());
    expect(
      rpc
          .fields['asset']!
          .structValue
          .fields[Constants.specialSigKey]!
          .stringValue,
      Constants.specialAssetSig,
    );
  });
}
