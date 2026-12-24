// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getConfiguration.
class const GetConfigurationResult({
  /// Allowed values of the configuration (also known as server parameter).
  final String? allowedValues,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Data type of the configuration (also known as server parameter).
  final String? dataType,

  /// Value assigned by default to the configuration (also known as server parameter).
  final String? defaultValue,

  /// Description of the configuration (also known as server parameter).
  final String? description,

  /// Link pointing to the documentation of the configuration (also known as server parameter).
  final String? documentationLink,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Indicates if the value assigned to the configuration (also known as server parameter) is pending a server restart for it to take effect.
  final bool? isConfigPendingRestart,

  /// Indicates if it's a dynamic (true) or static (false) configuration (also known as server parameter). Static server parameters require a server restart after changing the value assigned to them, for the change to take effect. Dynamic server parameters do not require a server restart after changing the value assigned to them, for the change to take effect.
  final bool? isDynamicConfig,

  /// Indicates if it's a read-only (true) or modifiable (false) configuration (also known as server parameter).
  final bool? isReadOnly,

  /// The name of the resource
  final String? name,

  /// Source of the value assigned to the configuration (also known as server parameter). Required to update the value assigned to a specific modifiable configuration.
  final String? source,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Units in which the configuration (also known as server parameter) value is expressed.
  final String? unit,

  /// Value of the configuration (also known as server parameter). Required to update the value assigned to a specific modifiable configuration.
  final String? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedValues': ?allowedValues,
      'azureApiVersion': ?azureApiVersion,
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
      'unit': ?unit,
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
      documentationLink: pulumi.decodeOptional(
        map['documentationLink'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isConfigPendingRestart: pulumi.decodeOptional(
        map['isConfigPendingRestart'],
        pulumi.decodeBool,
      ),
      isDynamicConfig: pulumi.decodeOptional(
        map['isDynamicConfig'],
        pulumi.decodeBool,
      ),
      isReadOnly: pulumi.decodeOptional(map['isReadOnly'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      unit: pulumi.decodeOptional(map['unit'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
    );
  }
}
