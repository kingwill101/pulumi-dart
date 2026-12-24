// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getNetworkDevice.
class const GetNetworkDeviceResult({
  /// Administrative state of the resource.
  final String? administrativeState,

  /// Switch configuration description.
  final String? annotation,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Configuration state of the resource.
  final String? configurationState,

  /// The host name of the device.
  final String? hostName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// Management IPv4 Address.
  final String? managementIpv4Address,

  /// Management IPv6 Address.
  final String? managementIpv6Address,

  /// The name of the resource
  final String? name,

  /// NetworkDeviceRole is the device role: Example: CE | ToR.
  final String? networkDeviceRole,

  /// Network Device SKU name.
  final String? networkDeviceSku,

  /// Reference to network rack resource id.
  final String? networkRackId,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Serial number of the device. Format of serial Number - Make;Model;HardwareRevisionId;SerialNumber.
  final String? serialNumber,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Current version of the device as defined in SKU.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrativeState': ?administrativeState,
      'annotation': ?annotation,
      'azureApiVersion': ?azureApiVersion,
      'configurationState': ?configurationState,
      'hostName': ?hostName,
      'id': ?id,
      'location': ?location,
      'managementIpv4Address': ?managementIpv4Address,
      'managementIpv6Address': ?managementIpv6Address,
      'name': ?name,
      'networkDeviceRole': ?networkDeviceRole,
      'networkDeviceSku': ?networkDeviceSku,
      'networkRackId': ?networkRackId,
      'provisioningState': ?provisioningState,
      'serialNumber': ?serialNumber,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administrativeState: pulumi.decodeOptional(
        map['administrativeState'],
        pulumi.decodeString,
      ),
      annotation: pulumi.decodeOptional(map['annotation'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      configurationState: pulumi.decodeOptional(
        map['configurationState'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeOptional(map['hostName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managementIpv4Address: pulumi.decodeOptional(
        map['managementIpv4Address'],
        pulumi.decodeString,
      ),
      managementIpv6Address: pulumi.decodeOptional(
        map['managementIpv6Address'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkDeviceRole: pulumi.decodeOptional(
        map['networkDeviceRole'],
        pulumi.decodeString,
      ),
      networkDeviceSku: pulumi.decodeOptional(
        map['networkDeviceSku'],
        pulumi.decodeString,
      ),
      networkRackId: pulumi.decodeOptional(
        map['networkRackId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptional(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
