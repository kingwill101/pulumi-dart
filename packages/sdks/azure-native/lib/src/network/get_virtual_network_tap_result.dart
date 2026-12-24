// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontend_ipconfiguration_response.dart';
import 'network_interface_ipconfiguration_response.dart';
import 'network_interface_tap_configuration_response.dart';

/// Result data returned by getVirtualNetworkTap.
class const GetVirtualNetworkTapResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The reference to the private IP address on the internal Load Balancer that will receive the tap.
  final FrontendIPConfigurationResponse?
  destinationLoadBalancerFrontEndIPConfiguration,

  /// The reference to the private IP Address of the collector nic that will receive the tap.
  final NetworkInterfaceIPConfigurationResponse?
  destinationNetworkInterfaceIPConfiguration,

  /// The VXLAN destination port that will receive the tapped traffic.
  final int? destinationPort,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// Specifies the list of resource IDs for the network interface IP configuration that needs to be tapped.
  final List<NetworkInterfaceTapConfigurationResponse>?
  networkInterfaceTapConfigurations,

  /// The provisioning state of the virtual network tap resource.
  final String? provisioningState,

  /// The resource GUID property of the virtual network tap resource.
  final String? resourceGuid,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'destinationLoadBalancerFrontEndIPConfiguration':
          ?destinationLoadBalancerFrontEndIPConfiguration?.toMap(),
      'destinationNetworkInterfaceIPConfiguration':
          ?destinationNetworkInterfaceIPConfiguration?.toMap(),
      'destinationPort': ?destinationPort,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'networkInterfaceTapConfigurations':
          ?switch (networkInterfaceTapConfigurations) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                NetworkInterfaceTapConfigurationResponse,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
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
      destinationLoadBalancerFrontEndIPConfiguration: pulumi
          .decodeNullableObject(
            map['destinationLoadBalancerFrontEndIPConfiguration'],
            FrontendIPConfigurationResponse.fromMap,
          ),
      destinationNetworkInterfaceIPConfiguration: pulumi.decodeNullableObject(
        map['destinationNetworkInterfaceIPConfiguration'],
        NetworkInterfaceIPConfigurationResponse.fromMap,
      ),
      destinationPort: pulumi.decodeOptional(
        map['destinationPort'],
        pulumi.decodeInt,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkInterfaceTapConfigurations: pulumi.decodeOptional(
        map['networkInterfaceTapConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceTapConfigurationResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
