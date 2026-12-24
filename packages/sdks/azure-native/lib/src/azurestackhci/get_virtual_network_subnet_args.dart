// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_get_virtual_network_subnet_args_doc}
/// Arguments for getVirtualNetworkSubnet.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_get_virtual_network_subnet_args_doc}
class const GetVirtualNetworkSubnetArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the virtual network subnet
  required final pulumi.Input<String> subnetName,

  /// Name of the virtual network
  required final pulumi.Input<String> virtualNetworkName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'subnetName': subnetName,
      'virtualNetworkName': virtualNetworkName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnetName: pulumi.decodeInput(map['subnetName'], pulumi.decodeString),
      virtualNetworkName: pulumi.decodeInput(
        map['virtualNetworkName'],
        pulumi.decodeString,
      ),
    );
  }
}
