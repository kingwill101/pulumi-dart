// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getNetworkPacketBroker.
class const GetNetworkPacketBrokerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// List of neighbor group IDs configured on NPB.
  final List<String>? neighborGroupIds,

  /// List of ARM resource IDs of Network Devices [NPB].
  final List<String>? networkDeviceIds,

  /// ARM resource ID of the Network Fabric.
  final String? networkFabricId,

  /// List of network Tap IDs configured on NPB.
  final List<String>? networkTapIds,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// List of network interfaces across NPB devices that are used to mirror source traffic.
  final List<String>? sourceInterfaceIds,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'neighborGroupIds': ?neighborGroupIds,
      'networkDeviceIds': ?networkDeviceIds,
      'networkFabricId': ?networkFabricId,
      'networkTapIds': ?networkTapIds,
      'provisioningState': ?provisioningState,
      'sourceInterfaceIds': ?sourceInterfaceIds,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      neighborGroupIds: pulumi.decodeOptional(
        map['neighborGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkDeviceIds: pulumi.decodeOptional(
        map['networkDeviceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkFabricId: pulumi.decodeOptional(
        map['networkFabricId'],
        pulumi.decodeString,
      ),
      networkTapIds: pulumi.decodeOptional(
        map['networkTapIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceInterfaceIds: pulumi.decodeOptional(
        map['sourceInterfaceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
    );
  }
}
