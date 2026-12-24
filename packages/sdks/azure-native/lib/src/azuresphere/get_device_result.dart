// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getDevice.
class const GetDeviceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// SKU of the chip
  final String? chipSku,

  /// Device ID
  final String? deviceId,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// OS version available for installation when update requested
  final String? lastAvailableOsVersion,

  /// OS version running on device when update requested
  final String? lastInstalledOsVersion,

  /// Time when update requested and new OS version available
  final String? lastOsUpdateUtc,

  /// Time when update was last requested
  final String? lastUpdateRequestUtc,

  /// The name of the resource
  final String? name,

  /// The status of the last operation.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'chipSku': ?chipSku,
      'deviceId': ?deviceId,
      'id': ?id,
      'lastAvailableOsVersion': ?lastAvailableOsVersion,
      'lastInstalledOsVersion': ?lastInstalledOsVersion,
      'lastOsUpdateUtc': ?lastOsUpdateUtc,
      'lastUpdateRequestUtc': ?lastUpdateRequestUtc,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      chipSku: pulumi.decodeOptional(map['chipSku'], pulumi.decodeString),
      deviceId: pulumi.decodeOptional(map['deviceId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastAvailableOsVersion: pulumi.decodeOptional(
        map['lastAvailableOsVersion'],
        pulumi.decodeString,
      ),
      lastInstalledOsVersion: pulumi.decodeOptional(
        map['lastInstalledOsVersion'],
        pulumi.decodeString,
      ),
      lastOsUpdateUtc: pulumi.decodeOptional(
        map['lastOsUpdateUtc'],
        pulumi.decodeString,
      ),
      lastUpdateRequestUtc: pulumi.decodeOptional(
        map['lastUpdateRequestUtc'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
