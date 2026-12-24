// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getConfiguration.
class const GetConfigurationResult({
  /// Allowed values of the configuration.
  final String? allowedValues,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Current value of the configuration.
  final String? currentValue,

  /// Data type of the configuration.
  final String? dataType,

  /// Default value of the configuration.
  final String? defaultValue,

  /// Description of the configuration.
  final String? description,

  /// The link used to get the document from community or Azure site.
  final String? documentationLink,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// If is the configuration pending restart or not.
  final String? isConfigPendingRestart,

  /// If is the configuration dynamic.
  final String? isDynamicConfig,

  /// If is the configuration read only.
  final String? isReadOnly,

  /// The name of the resource
  final String? name,

  /// Source of the configuration.
  final String? source,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Value of the configuration.
  final String? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedValues': ?allowedValues,
      'azureApiVersion': ?azureApiVersion,
      'currentValue': ?currentValue,
      'dataType': ?dataType,
      'defaultValue': ?defaultValue,
      'description': ?description,
      'documentationLink': ?documentationLink,
      'id': ?id,
      'isConfigPendingRestart': ?isConfigPendingRestart,
      'isDynamicConfig': ?isDynamicConfig,
      'isReadOnly': ?isReadOnly,
      'name': ?name,
      'source': ?source,
      'systemData': ?systemData?.toMap(),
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
      currentValue: pulumi.decodeOptional(
        map['currentValue'],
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
      documentationLink: pulumi.decodeOptional(
        map['documentationLink'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isConfigPendingRestart: pulumi.decodeOptional(
        map['isConfigPendingRestart'],
        pulumi.decodeString,
      ),
      isDynamicConfig: pulumi.decodeOptional(
        map['isDynamicConfig'],
        pulumi.decodeString,
      ),
      isReadOnly: pulumi.decodeOptional(map['isReadOnly'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
    );
  }
}
