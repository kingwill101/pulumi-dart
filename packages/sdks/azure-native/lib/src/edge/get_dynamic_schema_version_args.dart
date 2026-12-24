// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edge_get_dynamic_schema_version_args_doc}
/// Arguments for getDynamicSchemaVersion.
/// {@endtemplate}
/// {@macro pulumi_edge_get_dynamic_schema_version_args_doc}
class const GetDynamicSchemaVersionArgs({
  /// The name of the DynamicSchema
  required final pulumi.Input<String> dynamicSchemaName,

  /// The name of the DynamicSchemaVersion
  required final pulumi.Input<String> dynamicSchemaVersionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Schema
  required final pulumi.Input<String> schemaName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamicSchemaName': dynamicSchemaName,
      'dynamicSchemaVersionName': dynamicSchemaVersionName,
      'resourceGroupName': resourceGroupName,
      'schemaName': schemaName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dynamicSchemaName: pulumi.decodeInput(
        map['dynamicSchemaName'],
        pulumi.decodeString,
      ),
      dynamicSchemaVersionName: pulumi.decodeInput(
        map['dynamicSchemaVersionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
    );
  }
}
