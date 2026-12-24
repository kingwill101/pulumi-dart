// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'system_data_response.dart';
import 'virtual_network_properties_response_dhcp_options.dart';
import 'virtual_network_properties_response_subnets.dart';
import 'virtual_network_status_response.dart';

/// Result data returned by getVirtualNetwork.
class const GetVirtualNetworkResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// DhcpOptions contains an array of DNS servers available to VMs deployed in the virtual network. Standard DHCP option for a subnet overrides VNET DHCP options.
  final VirtualNetworkPropertiesResponseDhcpOptions? dhcpOptions,

  /// The extendedLocation of the resource.
  final ExtendedLocationResponse? extendedLocation,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Type of the network
  final String? networkType,

  /// Provisioning state of the virtual network.
  final String? provisioningState,

  /// The observed state of virtual networks
  final VirtualNetworkStatusResponse? status,

  /// Subnet - list of subnets under the virtual network
  final List<VirtualNetworkPropertiesResponseSubnets>? subnets,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// name of the network switch to be used for VMs
  final String? vmSwitchName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dhcpOptions': ?dhcpOptions?.toMap(),
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'networkType': ?networkType,
      'provisioningState': ?provisioningState,
      'status': ?status?.toMap(),
      'subnets': ?switch (subnets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualNetworkPropertiesResponseSubnets,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'vmSwitchName': ?vmSwitchName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dhcpOptions: pulumi.decodeNullableObject(
        map['dhcpOptions'],
        VirtualNetworkPropertiesResponseDhcpOptions.fromMap,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkType: pulumi.decodeOptional(
        map['networkType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        VirtualNetworkStatusResponse.fromMap,
      ),
      subnets: pulumi.decodeOptional(
        map['subnets'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkPropertiesResponseSubnets.fromMap,
        ),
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
      vmSwitchName: pulumi.decodeOptional(
        map['vmSwitchName'],
        pulumi.decodeString,
      ),
    );
  }
}
