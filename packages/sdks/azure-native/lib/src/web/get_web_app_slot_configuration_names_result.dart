// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getWebAppSlotConfigurationNames.
class const GetWebAppSlotConfigurationNamesResult({
  /// List of application settings names.
  final List<String>? appSettingNames,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// List of external Azure storage account identifiers.
  final List<String>? azureStorageConfigNames,

  /// List of connection string names.
  final List<String>? connectionStringNames,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of resource.
  final String? kind,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appSettingNames': ?appSettingNames,
      'azureApiVersion': ?azureApiVersion,
      'azureStorageConfigNames': ?azureStorageConfigNames,
      'connectionStringNames': ?connectionStringNames,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appSettingNames: pulumi.decodeOptional(
        map['appSettingNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureStorageConfigNames: pulumi.decodeOptional(
        map['azureStorageConfigNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectionStringNames: pulumi.decodeOptional(
        map['connectionStringNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
