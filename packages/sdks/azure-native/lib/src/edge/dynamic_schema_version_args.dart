// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_version_properties.dart';

/// {@template pulumi_edge_dynamic_schema_version_args_doc}
/// The set of arguments for DynamicSchemaVersion.
/// {@endtemplate}
/// {@macro pulumi_edge_dynamic_schema_version_args_doc}
class const DynamicSchemaVersionArgs({
  /// The name of the DynamicSchema
  required final pulumi.Input<String> dynamicSchemaName,

  /// The name of the DynamicSchemaVersion
  final pulumi.Input<String?>? dynamicSchemaVersionName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<SchemaVersionProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Schema
  required final pulumi.Input<String> schemaName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamicSchemaName': dynamicSchemaName,
      'dynamicSchemaVersionName': ?dynamicSchemaVersionName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SchemaVersionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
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
      dynamicSchemaVersionName: pulumi.decodeOptionalInput(
        map['dynamicSchemaVersionName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SchemaVersionProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
    );
  }
}
