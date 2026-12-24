// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CatalogTableStorageDescriptorSchemaReferenceSchemaId({
  /// Name of the schema registry that contains the schema. Must be provided when `schemaName` is specified and conflicts with `schemaArn`.
  final pulumi.Input<String?>? registryName,

  /// ARN of the schema. One of `schemaArn` or `schemaName` has to be provided.
  final pulumi.Input<String?>? schemaArn,

  /// Name of the schema. One of `schemaArn` or `schemaName` has to be provided.
  final pulumi.Input<String?>? schemaName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'registryName': ?registryName,
      'schemaArn': ?schemaArn,
      'schemaName': ?schemaName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      registryName: pulumi.decodeOptionalInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      schemaArn: pulumi.decodeOptionalInput(
        map['schemaArn'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeOptionalInput(
        map['schemaName'],
        pulumi.decodeString,
      ),
    );
  }
}
