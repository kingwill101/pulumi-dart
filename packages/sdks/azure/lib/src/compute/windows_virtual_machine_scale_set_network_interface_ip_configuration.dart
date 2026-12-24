// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_virtual_machine_scale_set_network_interface_ip_configuration_public_ip_address.dart';

class const WindowsVirtualMachineScaleSetNetworkInterfaceIpConfiguration({
  /// A list of Backend Address Pools ID's from a Application Gateway which this Virtual Machine Scale Set should be connected to.
  final pulumi.Input<List<String>?>? applicationGatewayBackendAddressPoolIds,

  /// A list of Application Security Group ID's which this Virtual Machine Scale Set should be connected to.
  final pulumi.Input<List<String>?>? applicationSecurityGroupIds,

  /// A list of Backend Address Pools ID's from a Load Balancer which this Virtual Machine Scale Set should be connected to.
  ///
  /// &gt; **Note:** When the Virtual Machine Scale Set is configured to have public IPs per instance are created with a load balancer, the SKU of the Virtual Machine instance IPs is determined by the SKU of the Virtual Machine Scale Sets Load Balancer (e.g. `Basic` or `Standard`). Alternatively, you may use the `publicIpPrefixId` field to generate instance-level IPs in a virtual machine scale set as well. The zonal properties of the prefix will be passed to the Virtual Machine instance IPs, though they will not be shown in the output. To view the public IP addresses assigned to the Virtual Machine Scale Sets Virtual Machine instances use the **az vmss list-instance-public-ips --resource-group `ResourceGroupName` --name `VirtualMachineScaleSetName`** CLI command.
  ///
  /// &gt; **Note:** When using this field you'll also need to configure a Rule for the Load Balancer, and use a `dependsOn` between this resource and the Load Balancer Rule.
  final pulumi.Input<List<String>?>? loadBalancerBackendAddressPoolIds,

  /// A list of NAT Rule ID's from a Load Balancer which this Virtual Machine Scale Set should be connected to.
  ///
  /// &gt; **Note:** When using this field you'll also need to configure a Rule for the Load Balancer, and use a `dependsOn` between this resource and the Load Balancer Rule.
  final pulumi.Input<List<String>?>? loadBalancerInboundNatRulesIds,

  /// The Name which should be used for this IP Configuration.
  required final pulumi.Input<String> name,

  /// Is this the Primary IP Configuration for this Network Interface? Defaults to `false`.
  ///
  /// &gt; **Note:** One `ipConfiguration` block must be marked as Primary for each Network Interface.
  final pulumi.Input<bool?>? primary,

  /// A `publicIpAddress` block as defined below.
  final pulumi.Input<
    List<
      WindowsVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddress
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
      'loadBalancerInboundNatRulesIds': ?loadBalancerInboundNatRulesIds,
      'name': name,
      'primary': ?primary,
      'publicIpAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WindowsVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddress
            >,
            List<Map<String, dynamic>>
          >(
            publicIpAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddress,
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
      loadBalancerInboundNatRulesIds: pulumi.decodeOptionalInput(
        map['loadBalancerInboundNatRulesIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      publicIpAddresses: pulumi.decodeOptionalInput(
        map['publicIpAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          WindowsVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddress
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
