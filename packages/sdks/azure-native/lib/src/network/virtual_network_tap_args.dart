// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontend_ipconfiguration.dart';
import 'network_interface_ipconfiguration.dart';

/// {@template pulumi_network_virtual_network_tap_args_doc}
/// The set of arguments for VirtualNetworkTap.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_network_tap_args_doc}
class const VirtualNetworkTapArgs({
  /// The reference to the private IP address on the internal Load Balancer that will receive the tap.
  final pulumi.Input<FrontendIPConfiguration?>?
  destinationLoadBalancerFrontEndIPConfiguration,

  /// The reference to the private IP Address of the collector nic that will receive the tap.
  final pulumi.Input<NetworkInterfaceIPConfiguration?>?
  destinationNetworkInterfaceIPConfiguration,

  /// The VXLAN destination port that will receive the tapped traffic.
  final pulumi.Input<int?>? destinationPort,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the virtual network tap.
  final pulumi.Input<String?>? tapName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationLoadBalancerFrontEndIPConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FrontendIPConfiguration,
            Map<String, dynamic>
          >(
            destinationLoadBalancerFrontEndIPConfiguration,
            (value) => value.toMap(),
          ),
      'destinationNetworkInterfaceIPConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInterfaceIPConfiguration,
            Map<String, dynamic>
          >(
            destinationNetworkInterfaceIPConfiguration,
            (value) => value.toMap(),
          ),
      'destinationPort': ?destinationPort,
      'id': ?id,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'tapName': ?tapName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationLoadBalancerFrontEndIPConfiguration: pulumi
          .decodeOptionalObjectInput(
            map['destinationLoadBalancerFrontEndIPConfiguration'],
            FrontendIPConfiguration.fromMap,
          ),
      destinationNetworkInterfaceIPConfiguration: pulumi
          .decodeOptionalObjectInput(
            map['destinationNetworkInterfaceIPConfiguration'],
            NetworkInterfaceIPConfiguration.fromMap,
          ),
      destinationPort: pulumi.decodeOptionalInput(
        map['destinationPort'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tapName: pulumi.decodeOptionalInput(map['tapName'], pulumi.decodeString),
    );
  }
}
