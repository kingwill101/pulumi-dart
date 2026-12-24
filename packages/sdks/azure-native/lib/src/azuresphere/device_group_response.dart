// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// An device group resource belonging to a product resource.
class const DeviceGroupResponse({
  /// Flag to define if the user allows for crash dump collection.
  final pulumi.Input<String?>? allowCrashDumpsCollection,

  /// Description of the device group.
  final pulumi.Input<String?>? description,

  /// Deployment status for the device group.
  required final pulumi.Input<bool> hasDeployment,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  required final pulumi.Input<String> id,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// Operating system feed type of the device group.
  final pulumi.Input<String?>? osFeedType,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Regional data boundary for the device group.
  final pulumi.Input<String?>? regionalDataBoundary,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,

  /// Update policy of the device group.
  final pulumi.Input<String?>? updatePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowCrashDumpsCollection': ?allowCrashDumpsCollection,
      'description': ?description,
      'hasDeployment': hasDeployment,
      'id': id,
      'name': name,
      'osFeedType': ?osFeedType,
      'provisioningState': provisioningState,
      'regionalDataBoundary': ?regionalDataBoundary,
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'type': type,
      'updatePolicy': ?updatePolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowCrashDumpsCollection: pulumi.decodeOptionalInput(
        map['allowCrashDumpsCollection'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      hasDeployment: pulumi.decodeInput(
        map['hasDeployment'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      osFeedType: pulumi.decodeOptionalInput(
        map['osFeedType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      regionalDataBoundary: pulumi.decodeOptionalInput(
        map['regionalDataBoundary'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      updatePolicy: pulumi.decodeOptionalInput(
        map['updatePolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
