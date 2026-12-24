// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space_response.dart';
import 'system_data_response.dart';
import 'virtual_network_peering_properties_format_databricks_virtual_network_response.dart';
import 'virtual_network_peering_properties_format_remote_virtual_network_response.dart';

/// Result data returned by getVNetPeering.
class const GetVNetPeeringResult({
  /// Whether the forwarded traffic from the VMs in the local virtual network will be allowed/disallowed in remote virtual network.
  final bool? allowForwardedTraffic,

  /// If gateway links can be used in remote virtual networking to link to this virtual network.
  final bool? allowGatewayTransit,

  /// Whether the VMs in the local virtual network space would be able to access the VMs in remote virtual network space.
  final bool? allowVirtualNetworkAccess,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The reference to the databricks virtual network address space.
  final AddressSpaceResponse? databricksAddressSpace,

  /// The remote virtual network should be in the same region. See here to learn more (https://docs.microsoft.com/en-us/azure/databricks/administration-guide/cloud-configurations/azure/vnet-peering).
  final VirtualNetworkPeeringPropertiesFormatDatabricksVirtualNetworkResponse?
  databricksVirtualNetwork,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The status of the virtual network peering.
  final String? peeringState,

  /// The provisioning state of the virtual network peering resource.
  final String? provisioningState,

  /// The reference to the remote virtual network address space.
  final AddressSpaceResponse? remoteAddressSpace,

  /// The remote virtual network should be in the same region. See here to learn more (https://docs.microsoft.com/en-us/azure/databricks/administration-guide/cloud-configurations/azure/vnet-peering).
  final VirtualNetworkPeeringPropertiesFormatRemoteVirtualNetworkResponse?
  remoteVirtualNetwork,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// If remote gateways can be used on this virtual network. If the flag is set to true, and allowGatewayTransit on remote peering is also true, virtual network will use gateways of remote virtual network for transit. Only one peering can have this flag set to true. This flag cannot be set if virtual network already has a gateway.
  final bool? useRemoteGateways,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowForwardedTraffic': ?allowForwardedTraffic,
      'allowGatewayTransit': ?allowGatewayTransit,
      'allowVirtualNetworkAccess': ?allowVirtualNetworkAccess,
      'azureApiVersion': ?azureApiVersion,
      'databricksAddressSpace': ?databricksAddressSpace?.toMap(),
      'databricksVirtualNetwork': ?databricksVirtualNetwork?.toMap(),
      'id': ?id,
      'name': ?name,
      'peeringState': ?peeringState,
      'provisioningState': ?provisioningState,
      'remoteAddressSpace': ?remoteAddressSpace?.toMap(),
      'remoteVirtualNetwork': ?remoteVirtualNetwork?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'useRemoteGateways': ?useRemoteGateways,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowForwardedTraffic: pulumi.decodeOptional(
        map['allowForwardedTraffic'],
        pulumi.decodeBool,
      ),
      allowGatewayTransit: pulumi.decodeOptional(
        map['allowGatewayTransit'],
        pulumi.decodeBool,
      ),
      allowVirtualNetworkAccess: pulumi.decodeOptional(
        map['allowVirtualNetworkAccess'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      databricksAddressSpace: pulumi.decodeNullableObject(
        map['databricksAddressSpace'],
        AddressSpaceResponse.fromMap,
      ),
      databricksVirtualNetwork: pulumi.decodeNullableObject(
        map['databricksVirtualNetwork'],
        VirtualNetworkPeeringPropertiesFormatDatabricksVirtualNetworkResponse
            .fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peeringState: pulumi.decodeOptional(
        map['peeringState'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      remoteAddressSpace: pulumi.decodeNullableObject(
        map['remoteAddressSpace'],
        AddressSpaceResponse.fromMap,
      ),
      remoteVirtualNetwork: pulumi.decodeNullableObject(
        map['remoteVirtualNetwork'],
        VirtualNetworkPeeringPropertiesFormatRemoteVirtualNetworkResponse
            .fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      useRemoteGateways: pulumi.decodeOptional(
        map['useRemoteGateways'],
        pulumi.decodeBool,
      ),
    );
  }
}
