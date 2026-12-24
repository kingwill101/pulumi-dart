// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity_response.dart';
import 'system_data_response.dart';

/// Result data returned by getNetworkBootstrapDevice.
class const GetNetworkBootstrapDeviceResult({
  /// Administrative state of the resource.
  final String? administrativeState,

  /// Switch configuration description.
  final String? annotation,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Configuration state of the resource.
  final String? configurationState,

  /// Dhcp server IPv4 Address.
  final String? dhcpV4ServerIpAddress,

  /// The host name of the device.
  final String? hostName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The managed service identities assigned to this resource.
  final ManagedServiceIdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Network Bootstrap Device SKU name.
  final String? networkDeviceSku,

  /// Associated Network Fabric Resource ID
  final String? networkFabricId,

  /// Primary Management IPv4 Address.
  final String? primaryManagementIpv4Address,

  /// Primary Management IPv6 Address.
  final String? primaryManagementIpv6Address,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Secondary Management IPv4 Address.
  final String? secondaryManagementIpv4Address,

  /// Secondary Management IPv6 Address.
  final String? secondaryManagementIpv6Address,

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
      'dhcpV4ServerIpAddress': ?dhcpV4ServerIpAddress,
      'hostName': ?hostName,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'networkDeviceSku': ?networkDeviceSku,
      'networkFabricId': ?networkFabricId,
      'primaryManagementIpv4Address': ?primaryManagementIpv4Address,
      'primaryManagementIpv6Address': ?primaryManagementIpv6Address,
      'provisioningState': ?provisioningState,
      'secondaryManagementIpv4Address': ?secondaryManagementIpv4Address,
      'secondaryManagementIpv6Address': ?secondaryManagementIpv6Address,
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
      dhcpV4ServerIpAddress: pulumi.decodeOptional(
        map['dhcpV4ServerIpAddress'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeOptional(map['hostName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkDeviceSku: pulumi.decodeOptional(
        map['networkDeviceSku'],
        pulumi.decodeString,
      ),
      networkFabricId: pulumi.decodeOptional(
        map['networkFabricId'],
        pulumi.decodeString,
      ),
      primaryManagementIpv4Address: pulumi.decodeOptional(
        map['primaryManagementIpv4Address'],
        pulumi.decodeString,
      ),
      primaryManagementIpv6Address: pulumi.decodeOptional(
        map['primaryManagementIpv6Address'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      secondaryManagementIpv4Address: pulumi.decodeOptional(
        map['secondaryManagementIpv4Address'],
        pulumi.decodeString,
      ),
      secondaryManagementIpv6Address: pulumi.decodeOptional(
        map['secondaryManagementIpv6Address'],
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
