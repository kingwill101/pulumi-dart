// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getDeviceGroup.
class const GetDeviceGroupResult({
  /// Flag to define if the user allows for crash dump collection.
  final String? allowCrashDumpsCollection,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Description of the device group.
  final String? description,

  /// Deployment status for the device group.
  final bool? hasDeployment,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Operating system feed type of the device group.
  final String? osFeedType,

  /// The status of the last operation.
  final String? provisioningState,

  /// Regional data boundary for the device group.
  final String? regionalDataBoundary,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Update policy of the device group.
  final String? updatePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowCrashDumpsCollection': ?allowCrashDumpsCollection,
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'hasDeployment': ?hasDeployment,
      'id': ?id,
      'name': ?name,
      'osFeedType': ?osFeedType,
      'provisioningState': ?provisioningState,
      'regionalDataBoundary': ?regionalDataBoundary,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'updatePolicy': ?updatePolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowCrashDumpsCollection: pulumi.decodeOptional(
        map['allowCrashDumpsCollection'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      hasDeployment: pulumi.decodeOptional(
        map['hasDeployment'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osFeedType: pulumi.decodeOptional(map['osFeedType'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      regionalDataBoundary: pulumi.decodeOptional(
        map['regionalDataBoundary'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatePolicy: pulumi.decodeOptional(
        map['updatePolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
