// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_version_properties.dart';

/// {@template pulumi_edge_schema_version_args_doc}
/// The set of arguments for SchemaVersion.
/// {@endtemplate}
/// {@macro pulumi_edge_schema_version_args_doc}
class const SchemaVersionArgs({
  /// The resource-specific properties for this resource.
  final pulumi.Input<SchemaVersionProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Schema
  required final pulumi.Input<String> schemaName,

  /// The name of the SchemaVersion
  final pulumi.Input<String?>? schemaVersionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SchemaVersionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'schemaName': schemaName,
      'schemaVersionName': ?schemaVersionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SchemaVersionProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
      schemaVersionName: pulumi.decodeOptionalInput(
        map['schemaVersionName'],
        pulumi.decodeString,
      ),
    );
  }
}
