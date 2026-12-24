// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_deviceregistry_schema_version_args_doc}
/// The set of arguments for SchemaVersion.
/// {@endtemplate}
/// {@macro pulumi_deviceregistry_schema_version_args_doc}
class const SchemaVersionArgs({
  /// Human-readable description of the schema.
  final pulumi.Input<String?>? description,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Schema content.
  required final pulumi.Input<String> schemaContent,

  /// Schema name parameter.
  required final pulumi.Input<String> schemaName,

  /// Schema registry name parameter.
  required final pulumi.Input<String> schemaRegistryName,

  /// Schema version name parameter.
  final pulumi.Input<String?>? schemaVersionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'resourceGroupName': resourceGroupName,
      'schemaContent': schemaContent,
      'schemaName': schemaName,
      'schemaRegistryName': schemaRegistryName,
      'schemaVersionName': ?schemaVersionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaContent: pulumi.decodeInput(
        map['schemaContent'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
      schemaRegistryName: pulumi.decodeInput(
        map['schemaRegistryName'],
        pulumi.decodeString,
      ),
      schemaVersionName: pulumi.decodeOptionalInput(
        map['schemaVersionName'],
        pulumi.decodeString,
      ),
    );
  }
}
