// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'orchestrated_virtual_machine_scale_set_network_interface_ip_configuration_public_ip_address.dart';

class const OrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfiguration({
  /// A list of Backend Address Pools IDs from a Application Gateway which this Virtual Machine Scale Set should be connected to.
  final pulumi.Input<List<String>?>? applicationGatewayBackendAddressPoolIds,

  /// A list of Application Security Group IDs which this Virtual Machine Scale Set should be connected to.
  final pulumi.Input<List<String>?>? applicationSecurityGroupIds,

  /// A list of Backend Address Pools IDs from a Load Balancer which this Virtual Machine Scale Set should be connected to.
  ///
  /// &gt; **Note:** When using this field you'll also need to configure a Rule for the Load Balancer, and use a dependsOn between this resource and the Load Balancer Rule.
  final pulumi.Input<List<String>?>? loadBalancerBackendAddressPoolIds,

  /// The Name which should be used for this IP Configuration.
  required final pulumi.Input<String> name,

  /// Is this the Primary IP Configuration for this Network Interface? Possible values are `true` and `false`. Defaults to `false`.
  ///
  /// &gt; **Note:** One `ipConfiguration` block must be marked as Primary for each Network Interface.
  final pulumi.Input<bool?>? primary,

  /// A `publicIpAddress` block as defined below.
  final pulumi.Input<
    List<
      OrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddress
    >?
  >?
  publicIpAddresses,

  /// The ID of the Subnet which this IP Configuration should be connected to.
  ///
  /// &gt; **Note:** `subnetId` is required if `version` is set to `IPv4`.
  final pulumi.Input<String?>? subnetId,

  /// The Internet Protocol Version which should be used for this IP Configuration. Possible values are `IPv4` and `IPv6`. Defaults to `IPv4`.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGatewayBackendAddressPoolIds':
          ?applicationGatewayBackendAddressPoolIds,
      'applicationSecurityGroupIds': ?applicationSecurityGroupIds,
      'loadBalancerBackendAddressPoolIds': ?loadBalancerBackendAddressPoolIds,
      'name': name,
      'primary': ?primary,
      'publicIpAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              OrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddress
            >,
            List<Map<String, dynamic>>
          >(
            publicIpAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  OrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnetId': ?subnetId,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGatewayBackendAddressPoolIds: pulumi.decodeOptionalInput(
        map['applicationGatewayBackendAddressPoolIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      applicationSecurityGroupIds: pulumi.decodeOptionalInput(
        map['applicationSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loadBalancerBackendAddressPoolIds: pulumi.decodeOptionalInput(
        map['loadBalancerBackendAddressPoolIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      publicIpAddresses: pulumi.decodeOptionalInput(
        map['publicIpAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          OrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddress
              .fromMap,
        ),
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
