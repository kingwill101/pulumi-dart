// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet_shared_public_ip_address_configuration_response.dart';

/// Property overrides on a subnet of a virtual network.
class const SubnetOverrideResponse({
  /// The name given to the subnet within the lab.
  final pulumi.Input<String?>? labSubnetName,

  /// The resource ID of the subnet.
  final pulumi.Input<String?>? resourceId,

  /// Properties that virtual machines on this subnet will share.
  final pulumi.Input<SubnetSharedPublicIpAddressConfigurationResponse?>?
  sharedPublicIpAddressConfiguration,

  /// Indicates whether this subnet can be used during virtual machine creation (i.e. Allow, Deny).
  final pulumi.Input<String?>? useInVmCreationPermission,

  /// Indicates whether public IP addresses can be assigned to virtual machines on this subnet (i.e. Allow, Deny).
  final pulumi.Input<String?>? usePublicIpAddressPermission,

  /// The virtual network pool associated with this subnet.
  final pulumi.Input<String?>? virtualNetworkPoolName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labSubnetName': ?labSubnetName,
      'resourceId': ?resourceId,
      'sharedPublicIpAddressConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetSharedPublicIpAddressConfigurationResponse,
            Map<String, dynamic>
          >(sharedPublicIpAddressConfiguration, (value) => value.toMap()),
      'useInVmCreationPermission': ?useInVmCreationPermission,
      'usePublicIpAddressPermission': ?usePublicIpAddressPermission,
      'virtualNetworkPoolName': ?virtualNetworkPoolName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labSubnetName: pulumi.decodeOptionalInput(
        map['labSubnetName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      sharedPublicIpAddressConfiguration: pulumi.decodeOptionalObjectInput(
        map['sharedPublicIpAddressConfiguration'],
        SubnetSharedPublicIpAddressConfigurationResponse.fromMap,
      ),
      useInVmCreationPermission: pulumi.decodeOptionalInput(
        map['useInVmCreationPermission'],
        pulumi.decodeString,
      ),
      usePublicIpAddressPermission: pulumi.decodeOptionalInput(
        map['usePublicIpAddressPermission'],
        pulumi.decodeString,
      ),
      virtualNetworkPoolName: pulumi.decodeOptionalInput(
        map['virtualNetworkPoolName'],
        pulumi.decodeString,
      ),
    );
  }
}
