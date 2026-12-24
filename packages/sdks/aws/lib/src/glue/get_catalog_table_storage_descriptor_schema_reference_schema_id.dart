// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCatalogTableStorageDescriptorSchemaReferenceSchemaId({
  /// Name of the schema registry that contains the schema.
  required final pulumi.Input<String> registryName,

  /// ARN of the schema.
  required final pulumi.Input<String> schemaArn,

  /// Name of the schema.
  required final pulumi.Input<String> schemaName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'registryName': registryName,
      'schemaArn': schemaArn,
      'schemaName': schemaName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      schemaArn: pulumi.decodeInput(map['schemaArn'], pulumi.decodeString),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
    );
  }
}
