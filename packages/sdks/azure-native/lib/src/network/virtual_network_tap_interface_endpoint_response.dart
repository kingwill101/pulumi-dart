// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontend_ipconfiguration_interface_endpoint_response.dart';
import 'network_interface_ipconfiguration_response.dart';
import 'network_interface_tap_configuration_interface_endpoint_response.dart';

/// Virtual Network Tap resource
class const VirtualNetworkTapInterfaceEndpointResponse({
  /// The reference to the private IP address on the internal Load Balancer that will receive the tap
  final pulumi.Input<FrontendIPConfigurationInterfaceEndpointResponse?>?
  destinationLoadBalancerFrontEndIPConfiguration,

  /// The reference to the private IP Address of the collector nic that will receive the tap
  final pulumi.Input<NetworkInterfaceIPConfigurationResponse?>?
  destinationNetworkInterfaceIPConfiguration,

  /// The VXLAN destination port that will receive the tapped traffic.
  final pulumi.Input<int?>? destinationPort,

  /// Gets a unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// Specifies the list of resource IDs for the network interface IP configuration that needs to be tapped.
  required final pulumi.Input<
    List<NetworkInterfaceTapConfigurationInterfaceEndpointResponse>
  >
  networkInterfaceTapConfigurations,

  /// The provisioning state of the virtual network tap. Possible values are: 'Updating', 'Deleting', and 'Failed'.
  required final pulumi.Input<String> provisioningState,

  /// The resourceGuid property of the virtual network tap.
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
            FrontendIPConfigurationInterfaceEndpointResponse,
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
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': name,
      'networkInterfaceTapConfigurations':
          pulumi.Input.mapInputValue<
            List<NetworkInterfaceTapConfigurationInterfaceEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaceTapConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceTapConfigurationInterfaceEndpointResponse,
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
            FrontendIPConfigurationInterfaceEndpointResponse.fromMap,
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
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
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
          NetworkInterfaceTapConfigurationInterfaceEndpointResponse.fromMap,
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
