// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSingleServerConfiguration.
class const GetSingleServerConfigurationResult({
  /// Allowed values of the configuration.
  final String? allowedValues,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Data type of the configuration.
  final String? dataType,

  /// Default value of the configuration.
  final String? defaultValue,

  /// Description of the configuration.
  final String? description,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Source of the configuration.
  final String? source,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Value of the configuration.
  final String? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedValues': ?allowedValues,
      'azureApiVersion': ?azureApiVersion,
      'dataType': ?dataType,
      'defaultValue': ?defaultValue,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'source': ?source,
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValues: pulumi.decodeOptional(
        map['allowedValues'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeOptional(map['dataType'], pulumi.decodeString),
      defaultValue: pulumi.decodeOptional(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
    );
  }
}
