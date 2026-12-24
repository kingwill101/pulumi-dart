// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edge_get_schema_version_args_doc}
/// Arguments for getSchemaVersion.
/// {@endtemplate}
/// {@macro pulumi_edge_get_schema_version_args_doc}
class const GetSchemaVersionArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Schema
  required final pulumi.Input<String> schemaName,

  /// The name of the SchemaVersion
  required final pulumi.Input<String> schemaVersionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'schemaName': schemaName,
      'schemaVersionName': schemaVersionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
      schemaVersionName: pulumi.decodeInput(
        map['schemaVersionName'],
        pulumi.decodeString,
      ),
    );
  }
}
