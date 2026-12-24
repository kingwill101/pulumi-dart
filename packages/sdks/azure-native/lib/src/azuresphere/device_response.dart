// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// An device resource belonging to a device group resource.
class const DeviceResponse({
  /// SKU of the chip
  required final pulumi.Input<String> chipSku,

  /// Device ID
  final pulumi.Input<String?>? deviceId,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  required final pulumi.Input<String> id,

  /// OS version available for installation when update requested
  required final pulumi.Input<String> lastAvailableOsVersion,

  /// OS version running on device when update requested
  required final pulumi.Input<String> lastInstalledOsVersion,

  /// Time when update requested and new OS version available
  required final pulumi.Input<String> lastOsUpdateUtc,

  /// Time when update was last requested
  required final pulumi.Input<String> lastUpdateRequestUtc,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chipSku': chipSku,
      'deviceId': ?deviceId,
      'id': id,
      'lastAvailableOsVersion': lastAvailableOsVersion,
      'lastInstalledOsVersion': lastInstalledOsVersion,
      'lastOsUpdateUtc': lastOsUpdateUtc,
      'lastUpdateRequestUtc': lastUpdateRequestUtc,
      'name': name,
      'provisioningState': provisioningState,
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chipSku: pulumi.decodeInput(map['chipSku'], pulumi.decodeString),
      deviceId: pulumi.decodeOptionalInput(
        map['deviceId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastAvailableOsVersion: pulumi.decodeInput(
        map['lastAvailableOsVersion'],
        pulumi.decodeString,
      ),
      lastInstalledOsVersion: pulumi.decodeInput(
        map['lastInstalledOsVersion'],
        pulumi.decodeString,
      ),
      lastOsUpdateUtc: pulumi.decodeInput(
        map['lastOsUpdateUtc'],
        pulumi.decodeString,
      ),
      lastUpdateRequestUtc: pulumi.decodeInput(
        map['lastUpdateRequestUtc'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
