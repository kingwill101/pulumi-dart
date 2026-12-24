// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_deviceregistry_schema_args_doc}
/// The set of arguments for Schema.
/// {@endtemplate}
/// {@macro pulumi_deviceregistry_schema_args_doc}
class const SchemaArgs({
  /// Human-readable description of the schema.
  final pulumi.Input<String?>? description,

  /// Human-readable display name.
  final pulumi.Input<String?>? displayName,

  /// Format of the schema.
  required final pulumi.Input<dynamic> format,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Schema name parameter.
  final pulumi.Input<String?>? schemaName,

  /// Schema registry name parameter.
  required final pulumi.Input<String> schemaRegistryName,

  /// Type of the schema.
  required final pulumi.Input<dynamic> schemaType,

  /// Schema tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'format': format,
      'resourceGroupName': resourceGroupName,
      'schemaName': ?schemaName,
      'schemaRegistryName': schemaRegistryName,
      'schemaType': schemaType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeInput(map['format'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeOptionalInput(
        map['schemaName'],
        pulumi.decodeString,
      ),
      schemaRegistryName: pulumi.decodeInput(
        map['schemaRegistryName'],
        pulumi.decodeString,
      ),
      schemaType: pulumi.decodeInput(map['schemaType'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
