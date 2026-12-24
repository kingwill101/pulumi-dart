// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_orchestrated_virtual_machine_scale_set_network_interface_ip_configuration.dart';

class const GetOrchestratedVirtualMachineScaleSetNetworkInterface({
  /// Is accelerated networking enabled?
  required final pulumi.Input<bool> acceleratedNetworkingEnabled,

  /// An array of the DNS servers in use.
  required final pulumi.Input<List<String>> dnsServers,

  /// An `ipConfiguration` block as documented below.
  required final pulumi.Input<
    List<GetOrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfiguration>
  >
  ipConfigurations,

  /// Is IP forwarding enabled?
  required final pulumi.Input<bool> ipForwardingEnabled,

  /// The name of this Orchestrated Virtual Machine Scale Set.
  required final pulumi.Input<String> name,

  /// The identifier for the network security group.
  required final pulumi.Input<String> networkSecurityGroupId,

  /// If this ipConfiguration is the primary one.
  required final pulumi.Input<bool> primary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratedNetworkingEnabled': acceleratedNetworkingEnabled,
      'dnsServers': dnsServers,
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetOrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetOrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipForwardingEnabled': ipForwardingEnabled,
      'name': name,
      'networkSecurityGroupId': networkSecurityGroupId,
      'primary': primary,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratedNetworkingEnabled: pulumi.decodeInput(
        map['acceleratedNetworkingEnabled'],
        pulumi.decodeBool,
      ),
      dnsServers: pulumi.decodeInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipConfigurations: pulumi.decodeInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfiguration
              .fromMap,
        ),
      ),
      ipForwardingEnabled: pulumi.decodeInput(
        map['ipForwardingEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkSecurityGroupId: pulumi.decodeInput(
        map['networkSecurityGroupId'],
        pulumi.decodeString,
      ),
      primary: pulumi.decodeInput(map['primary'], pulumi.decodeBool),
    );
  }
}
