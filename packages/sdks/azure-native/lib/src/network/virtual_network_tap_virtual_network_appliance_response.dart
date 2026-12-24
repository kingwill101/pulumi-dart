// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontend_ipconfiguration_virtual_network_appliance_response.dart';
import 'network_interface_ipconfiguration_response.dart';
import 'network_interface_tap_configuration_response.dart';

/// Virtual Network Tap resource.
class const VirtualNetworkTapVirtualNetworkApplianceResponse({
  /// The reference to the private IP address on the internal Load Balancer that will receive the tap.
  final pulumi.Input<FrontendIPConfigurationVirtualNetworkApplianceResponse?>?
  destinationLoadBalancerFrontEndIPConfiguration,

  /// The reference to the private IP Address of the collector nic that will receive the tap.
  final pulumi.Input<NetworkInterfaceIPConfigurationResponse?>?
  destinationNetworkInterfaceIPConfiguration,

  /// The VXLAN destination port that will receive the tapped traffic.
  final pulumi.Input<int?>? destinationPort,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// Specifies the list of resource IDs for the network interface IP configuration that needs to be tapped.
  required final pulumi.Input<List<NetworkInterfaceTapConfigurationResponse>>
  networkInterfaceTapConfigurations,

  /// The provisioning state of the virtual network tap resource.
  required final pulumi.Input<String> provisioningState,

  /// The resource GUID property of the virtual network tap resource.
  required final pulumi.Input<String> resourceGuid,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationLoadBalancerFrontEndIPConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FrontendIPConfigurationVirtualNetworkApplianceResponse,
            Map<String, dynamic>
          >(
            destinationLoadBalancerFrontEndIPConfiguration,
            (value) => value.toMap(),
          ),
      'destinationNetworkInterfaceIPConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInterfaceIPConfigurationResponse,
            Map<String, dynamic>
          >(
            destinationNetworkInterfaceIPConfiguration,
            (value) => value.toMap(),
          ),
      'destinationPort': ?destinationPort,
      'etag': etag,
      'id': ?id,
      'location': ?location,
      'name': name,
      'networkInterfaceTapConfigurations':
          pulumi.Input.mapInputValue<
            List<NetworkInterfaceTapConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaceTapConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceTapConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'resourceGuid': resourceGuid,
      'tags': ?tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationLoadBalancerFrontEndIPConfiguration: pulumi
          .decodeOptionalObjectInput(
            map['destinationLoadBalancerFrontEndIPConfiguration'],
            FrontendIPConfigurationVirtualNetworkApplianceResponse.fromMap,
          ),
      destinationNetworkInterfaceIPConfiguration: pulumi
          .decodeOptionalObjectInput(
            map['destinationNetworkInterfaceIPConfiguration'],
            NetworkInterfaceIPConfigurationResponse.fromMap,
          ),
      destinationPort: pulumi.decodeOptionalInput(
        map['destinationPort'],
        pulumi.decodeInt,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkInterfaceTapConfigurations: pulumi.decodeInput(
        map['networkInterfaceTapConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceTapConfigurationResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
