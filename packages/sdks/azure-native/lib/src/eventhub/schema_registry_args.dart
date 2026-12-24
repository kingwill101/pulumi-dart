// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventhub_schema_registry_args_doc}
/// The set of arguments for SchemaRegistry.
/// {@endtemplate}
/// {@macro pulumi_eventhub_schema_registry_args_doc}
class const SchemaRegistryArgs({
  /// dictionary object for SchemaGroup group properties
  final pulumi.Input<Map<String, String>?>? groupProperties,

  /// The Namespace name
  required final pulumi.Input<String> namespaceName,

  /// Name of the resource group within the azure subscription.
  required final pulumi.Input<String> resourceGroupName,
  final pulumi.Input<dynamic>? schemaCompatibility,

  /// The Schema Group name
  final pulumi.Input<String?>? schemaGroupName,
  final pulumi.Input<dynamic>? schemaType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupProperties': ?groupProperties,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
      'schemaCompatibility': ?schemaCompatibility,
      'schemaGroupName': ?schemaGroupName,
      'schemaType': ?schemaType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupProperties: pulumi.decodeOptionalInput(
        map['groupProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaCompatibility: pulumi.decodeOptionalInput(
        map['schemaCompatibility'],
        (value) => value,
      ),
      schemaGroupName: pulumi.decodeOptionalInput(
        map['schemaGroupName'],
        pulumi.decodeString,
      ),
      schemaType: pulumi.decodeOptionalInput(
        map['schemaType'],
        (value) => value,
      ),
    );
  }
}
