// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_network_configuration_properties_response.dart';
import 'system_data_response.dart';
import 'terminal_server_configuration_response.dart';

/// Result data returned by getNetworkFabric.
class const GetNetworkFabricResult({
  /// Administrative state of the resource.
  final String? administrativeState,

  /// Switch configuration description.
  final String? annotation,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Configuration state of the resource.
  final String? configurationState,

  /// ASN of CE devices for CE/PE connectivity.
  final double? fabricASN,

  /// The version of Network Fabric.
  final String? fabricVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// IPv4Prefix for Management Network. Example: 10.1.0.0/19.
  final String? ipv4Prefix,

  /// IPv6Prefix for Management Network. Example: 3FFE:FFFF:0:CD40::/59
  final String? ipv6Prefix,

  /// List of L2 Isolation Domain resource IDs under the Network Fabric.
  final List<String>? l2IsolationDomains,

  /// List of L3 Isolation Domain resource IDs under the Network Fabric.
  final List<String>? l3IsolationDomains,

  /// The geo-location where the resource lives
  final String? location,

  /// Configuration to be used to setup the management network.
  final ManagementNetworkConfigurationPropertiesResponse?
  managementNetworkConfiguration,

  /// The name of the resource
  final String? name,

  /// Azure resource ID for the NetworkFabricController the NetworkFabric belongs.
  final String? networkFabricControllerId,

  /// Supported Network Fabric SKU.Example: Compute / Aggregate racks. Once the user chooses a particular SKU, only supported racks can be added to the Network Fabric. The SKU determines whether it is a single / multi rack Network Fabric.
  final String? networkFabricSku,

  /// Provides you the latest status of the NFC service, whether it is Accepted, updating, Succeeded or Failed. During this process, the states keep changing based on the status of NFC provisioning.
  final String? provisioningState,

  /// Number of compute racks associated to Network Fabric.
  final int? rackCount,

  /// List of NetworkRack resource IDs under the Network Fabric. The number of racks allowed depends on the Network Fabric SKU.
  final List<String>? racks,

  /// Array of router IDs.
  final List<String>? routerIds,

  /// Number of servers.Possible values are from 1-16.
  final int? serverCountPerRack,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Network and credentials configuration currently applied to terminal server.
  final TerminalServerConfigurationResponse? terminalServerConfiguration,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrativeState': ?administrativeState,
      'annotation': ?annotation,
      'azureApiVersion': ?azureApiVersion,
      'configurationState': ?configurationState,
      'fabricASN': ?fabricASN,
      'fabricVersion': ?fabricVersion,
      'id': ?id,
      'ipv4Prefix': ?ipv4Prefix,
      'ipv6Prefix': ?ipv6Prefix,
      'l2IsolationDomains': ?l2IsolationDomains,
      'l3IsolationDomains': ?l3IsolationDomains,
      'location': ?location,
      'managementNetworkConfiguration': ?managementNetworkConfiguration
          ?.toMap(),
      'name': ?name,
      'networkFabricControllerId': ?networkFabricControllerId,
      'networkFabricSku': ?networkFabricSku,
      'provisioningState': ?provisioningState,
      'rackCount': ?rackCount,
      'racks': ?racks,
      'routerIds': ?routerIds,
      'serverCountPerRack': ?serverCountPerRack,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'terminalServerConfiguration': ?terminalServerConfiguration?.toMap(),
      'type': ?type,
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
      fabricASN: pulumi.decodeOptional(map['fabricASN'], pulumi.decodeNumber),
      fabricVersion: pulumi.decodeOptional(
        map['fabricVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipv4Prefix: pulumi.decodeOptional(map['ipv4Prefix'], pulumi.decodeString),
      ipv6Prefix: pulumi.decodeOptional(map['ipv6Prefix'], pulumi.decodeString),
      l2IsolationDomains: pulumi.decodeOptional(
        map['l2IsolationDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      l3IsolationDomains: pulumi.decodeOptional(
        map['l3IsolationDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managementNetworkConfiguration: pulumi.decodeNullableObject(
        map['managementNetworkConfiguration'],
        ManagementNetworkConfigurationPropertiesResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkFabricControllerId: pulumi.decodeOptional(
        map['networkFabricControllerId'],
        pulumi.decodeString,
      ),
      networkFabricSku: pulumi.decodeOptional(
        map['networkFabricSku'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      rackCount: pulumi.decodeOptional(map['rackCount'], pulumi.decodeInt),
      racks: pulumi.decodeOptional(
        map['racks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      routerIds: pulumi.decodeOptional(
        map['routerIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serverCountPerRack: pulumi.decodeOptional(
        map['serverCountPerRack'],
        pulumi.decodeInt,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      terminalServerConfiguration: pulumi.decodeNullableObject(
        map['terminalServerConfiguration'],
        TerminalServerConfigurationResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
