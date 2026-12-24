// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_deviceregistry_get_schema_version_args_doc}
/// Arguments for getSchemaVersion.
/// {@endtemplate}
/// {@macro pulumi_deviceregistry_get_schema_version_args_doc}
class const GetSchemaVersionArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Schema name parameter.
  required final pulumi.Input<String> schemaName,

  /// Schema registry name parameter.
  required final pulumi.Input<String> schemaRegistryName,

  /// Schema version name parameter.
  required final pulumi.Input<String> schemaVersionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'schemaName': schemaName,
      'schemaRegistryName': schemaRegistryName,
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
      schemaRegistryName: pulumi.decodeInput(
        map['schemaRegistryName'],
        pulumi.decodeString,
      ),
      schemaVersionName: pulumi.decodeInput(
        map['schemaVersionName'],
        pulumi.decodeString,
      ),
    );
  }
}
