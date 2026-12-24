// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_subnet_shared_public_ip_address.dart';

class const VirtualNetworkSubnet({
  /// Specifies the name of the Dev Test Virtual Network. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `sharedPublicIpAddress` block as defined below.
  final pulumi.Input<VirtualNetworkSubnetSharedPublicIpAddress?>?
  sharedPublicIpAddress,

  /// Can this subnet be used for creating Virtual Machines? Possible values are `Allow`, `Default` and `Deny`. Defaults to `Allow`.
  final pulumi.Input<String?>? useInVirtualMachineCreation,

  /// Can Virtual Machines in this Subnet use Public IP Addresses? Possible values are `Allow`, `Default` and `Deny`. Defaults to `Allow`.
  final pulumi.Input<String?>? usePublicIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'sharedPublicIpAddress':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkSubnetSharedPublicIpAddress,
            Map<String, dynamic>
          >(sharedPublicIpAddress, (value) => value.toMap()),
      'useInVirtualMachineCreation': ?useInVirtualMachineCreation,
      'usePublicIpAddress': ?usePublicIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sharedPublicIpAddress: pulumi.decodeOptionalObjectInput(
        map['sharedPublicIpAddress'],
        VirtualNetworkSubnetSharedPublicIpAddress.fromMap,
      ),
      useInVirtualMachineCreation: pulumi.decodeOptionalInput(
        map['useInVirtualMachineCreation'],
        pulumi.decodeString,
      ),
      usePublicIpAddress: pulumi.decodeOptionalInput(
        map['usePublicIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
