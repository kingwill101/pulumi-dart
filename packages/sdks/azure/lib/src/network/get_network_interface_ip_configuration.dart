// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkInterfaceIpConfiguration({
  /// A list of Backend Address Pool IDs within a Application Gateway that this Network Interface is connected to.
  required final pulumi.Input<List<String>>
  applicationGatewayBackendAddressPoolsIds,
  required final pulumi.Input<List<String>> applicationSecurityGroupIds,

  /// The Frontend IP Configuration ID of a Gateway SKU Load Balancer the Network Interface is consuming.
  required final pulumi.Input<String>
  gatewayLoadBalancerFrontendIpConfigurationId,

  /// A list of Backend Address Pool IDs within a Load Balancer that this Network Interface is connected to.
  required final pulumi.Input<List<String>> loadBalancerBackendAddressPoolsIds,

  /// A list of Inbound NAT Rule IDs within a Load Balancer that this Network Interface is connected to.
  required final pulumi.Input<List<String>> loadBalancerInboundNatRulesIds,

  /// Specifies the name of the Network Interface.
  required final pulumi.Input<String> name,

  /// is this the Primary IP Configuration for this Network Interface?
  required final pulumi.Input<bool> primary,

  /// The Private IP Address assigned to this Network Interface.
  required final pulumi.Input<String> privateIpAddress,

  /// The IP Address allocation type for the Private address, such as `Dynamic` or `Static`.
  required final pulumi.Input<String> privateIpAddressAllocation,
  required final pulumi.Input<String> privateIpAddressVersion,

  /// The ID of the Public IP Address which is connected to this Network Interface.
  required final pulumi.Input<String> publicIpAddressId,

  /// The ID of the Subnet which the Network Interface is connected to.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGatewayBackendAddressPoolsIds':
          applicationGatewayBackendAddressPoolsIds,
      'applicationSecurityGroupIds': applicationSecurityGroupIds,
      'gatewayLoadBalancerFrontendIpConfigurationId':
          gatewayLoadBalancerFrontendIpConfigurationId,
      'loadBalancerBackendAddressPoolsIds': loadBalancerBackendAddressPoolsIds,
      'loadBalancerInboundNatRulesIds': loadBalancerInboundNatRulesIds,
      'name': name,
      'primary': primary,
      'privateIpAddress': privateIpAddress,
      'privateIpAddressAllocation': privateIpAddressAllocation,
      'privateIpAddressVersion': privateIpAddressVersion,
      'publicIpAddressId': publicIpAddressId,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGatewayBackendAddressPoolsIds: pulumi.decodeInput(
        map['applicationGatewayBackendAddressPoolsIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      applicationSecurityGroupIds: pulumi.decodeInput(
        map['applicationSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gatewayLoadBalancerFrontendIpConfigurationId: pulumi.decodeInput(
        map['gatewayLoadBalancerFrontendIpConfigurationId'],
        pulumi.decodeString,
      ),
      loadBalancerBackendAddressPoolsIds: pulumi.decodeInput(
        map['loadBalancerBackendAddressPoolsIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loadBalancerInboundNatRulesIds: pulumi.decodeInput(
        map['loadBalancerInboundNatRulesIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      primary: pulumi.decodeInput(map['primary'], pulumi.decodeBool),
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddressAllocation: pulumi.decodeInput(
        map['privateIpAddressAllocation'],
        pulumi.decodeString,
      ),
      privateIpAddressVersion: pulumi.decodeInput(
        map['privateIpAddressVersion'],
        pulumi.decodeString,
      ),
      publicIpAddressId: pulumi.decodeInput(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
