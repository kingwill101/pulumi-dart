// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_orchestrated_virtual_machine_scale_set_network_interface_ip_configuration_public_ip_address.dart';

class const GetOrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfiguration({
  /// An array of references to backend address pools of application gateways.
  required final pulumi.Input<List<String>>
  applicationGatewayBackendAddressPoolIds,

  /// The application security group IDs to use.
  required final pulumi.Input<List<String>> applicationSecurityGroupIds,

  /// An array of references to backend address pools of load balancers.
  required final pulumi.Input<List<String>> loadBalancerBackendAddressPoolIds,

  /// An array of references to inbound NAT pools for load balancers.
  required final pulumi.Input<List<String>> loadBalancerInboundNatRulesIds,

  /// The name of this Orchestrated Virtual Machine Scale Set.
  required final pulumi.Input<String> name,

  /// If this ipConfiguration is the primary one.
  required final pulumi.Input<bool> primary,

  /// The virtual machines scale set IP Configuration's PublicIPAddress configuration. The `publicIpAddress` is documented below.
  required final pulumi.Input<
    List<
      GetOrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddress
    >
  >
  publicIpAddresses,

  /// The identifier of the subnet.
  required final pulumi.Input<String> subnetId,

  /// The Internet Protocol Version of the public IP address.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGatewayBackendAddressPoolIds':
          applicationGatewayBackendAddressPoolIds,
      'applicationSecurityGroupIds': applicationSecurityGroupIds,
      'loadBalancerBackendAddressPoolIds': loadBalancerBackendAddressPoolIds,
      'loadBalancerInboundNatRulesIds': loadBalancerInboundNatRulesIds,
      'name': name,
      'primary': primary,
      'publicIpAddresses':
          pulumi.Input.mapInputValue<
            List<
              GetOrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddress
            >,
            List<Map<String, dynamic>>
          >(
            publicIpAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  GetOrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnetId': subnetId,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGatewayBackendAddressPoolIds: pulumi.decodeInput(
        map['applicationGatewayBackendAddressPoolIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      applicationSecurityGroupIds: pulumi.decodeInput(
        map['applicationSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loadBalancerBackendAddressPoolIds: pulumi.decodeInput(
        map['loadBalancerBackendAddressPoolIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loadBalancerInboundNatRulesIds: pulumi.decodeInput(
        map['loadBalancerInboundNatRulesIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      primary: pulumi.decodeInput(map['primary'], pulumi.decodeBool),
      publicIpAddresses: pulumi.decodeInput(
        map['publicIpAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddress
              .fromMap,
        ),
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
