// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_ipaddress.dart';
import 'subnet.dart';

/// {@template pulumi_network_virtual_hub_ip_configuration_args_doc}
/// The set of arguments for VirtualHubIpConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_hub_ip_configuration_args_doc}
class const VirtualHubIpConfigurationArgs({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the ipconfig.
  final pulumi.Input<String?>? ipConfigName,

  /// Name of the Ip Configuration.
  final pulumi.Input<String?>? name,

  /// The private IP address of the IP configuration.
  final pulumi.Input<String?>? privateIPAddress,

  /// The private IP address allocation method.
  final pulumi.Input<dynamic>? privateIPAllocationMethod,

  /// The reference to the public IP resource.
  final pulumi.Input<PublicIPAddress?>? publicIPAddress,

  /// The resource group name of the VirtualHub.
  required final pulumi.Input<String> resourceGroupName,

  /// The reference to the subnet resource.
  final pulumi.Input<Subnet?>? subnet,

  /// The name of the VirtualHub.
  required final pulumi.Input<String> virtualHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'ipConfigName': ?ipConfigName,
      'name': ?name,
      'privateIPAddress': ?privateIPAddress,
      'privateIPAllocationMethod': ?privateIPAllocationMethod,
      'publicIPAddress':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddress,
            Map<String, dynamic>
          >(publicIPAddress, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<Subnet, Map<String, dynamic>>(
            subnet,
            (value) => value.toMap(),
          ),
      'virtualHubName': virtualHubName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipConfigName: pulumi.decodeOptionalInput(
        map['ipConfigName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      privateIPAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIPAllocationMethod'],
        (value) => value,
      ),
      publicIPAddress: pulumi.decodeOptionalObjectInput(
        map['publicIPAddress'],
        PublicIPAddress.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeOptionalObjectInput(map['subnet'], Subnet.fromMap),
      virtualHubName: pulumi.decodeInput(
        map['virtualHubName'],
        pulumi.decodeString,
      ),
    );
  }
}
