// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipconfiguration_arm_reference_response.dart';
import 'logical_network_arm_reference_response.dart';
import 'virtual_network_arm_reference_response.dart';
import 'virtual_network_subnet_arm_reference_response.dart';

/// LoadBalancer Backend Address properties
class const LoadBalancerBackendAddressPropertiesResponse({
  /// admin state - if set to false, the address is removed from the pool
  final pulumi.Input<String?>? adminState,

  /// IP address of the backend target. Populated automatically from the referenced IP configuration.
  required final pulumi.Input<String> ipAddress,

  /// Reference to the logical network containing this backend address. Populated automatically from the referenced IP configuration. Mutually exclusive with subnet and virtualNetwork.
  required final pulumi.Input<LogicalNetworkArmReferenceResponse>
  logicalNetwork,

  /// Nic Based backend-ip association
  final pulumi.Input<IPConfigurationArmReferenceResponse?>?
  networkInterfaceIPConfiguration,

  /// Reference to the subnet containing the backend address. Populated automatically from the referenced IP configuration. Mutually exclusive with logicalNetwork.
  required final pulumi.Input<VirtualNetworkSubnetArmReferenceResponse> subnet,

  /// Reference to the virtual network containing the backend address. Populated automatically from the referenced IP configuration. Mutually exclusive with logicalNetwork.
  required final pulumi.Input<VirtualNetworkArmReferenceResponse>
  virtualNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminState': ?adminState,
      'ipAddress': ipAddress,
      'logicalNetwork':
          pulumi.Input.mapInputValue<
            LogicalNetworkArmReferenceResponse,
            Map<String, dynamic>
          >(logicalNetwork, (value) => value.toMap()),
      'networkInterfaceIPConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IPConfigurationArmReferenceResponse,
            Map<String, dynamic>
          >(networkInterfaceIPConfiguration, (value) => value.toMap()),
      'subnet':
          pulumi.Input.mapInputValue<
            VirtualNetworkSubnetArmReferenceResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
      'virtualNetwork':
          pulumi.Input.mapInputValue<
            VirtualNetworkArmReferenceResponse,
            Map<String, dynamic>
          >(virtualNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminState: pulumi.decodeOptionalInput(
        map['adminState'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      logicalNetwork: pulumi.decodeObjectInput(
        map['logicalNetwork'],
        LogicalNetworkArmReferenceResponse.fromMap,
      ),
      networkInterfaceIPConfiguration: pulumi.decodeOptionalObjectInput(
        map['networkInterfaceIPConfiguration'],
        IPConfigurationArmReferenceResponse.fromMap,
      ),
      subnet: pulumi.decodeObjectInput(
        map['subnet'],
        VirtualNetworkSubnetArmReferenceResponse.fromMap,
      ),
      virtualNetwork: pulumi.decodeObjectInput(
        map['virtualNetwork'],
        VirtualNetworkArmReferenceResponse.fromMap,
      ),
    );
  }
}
