// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSchema.
class const GetSchemaResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Free-form schema entity description.
  final String? description,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Schema Type. Immutable.
  final String? schemaType,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Json-encoded string for non json-based schema.
  final String? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'schemaType': ?schemaType,
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      schemaType: pulumi.decodeOptional(map['schemaType'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
    );
  }
}
