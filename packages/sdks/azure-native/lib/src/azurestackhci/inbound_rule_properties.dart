// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipconfiguration_arm_reference.dart';
import 'public_ipaddress_arm_reference.dart';

/// Inbound rule properties - extends InboundNATRuleProperties with additional status tracking
class const InboundRuleProperties({
  /// IP configuration for the target backend.
  required final pulumi.Input<IPConfigurationArmReference>
  backendIPConfiguration,

  /// backend Port for the inbound rule
  required final pulumi.Input<int> backendPort,

  /// Frontend Port for the inbound rule
  required final pulumi.Input<int> frontendPort,

  /// Protocol for the NAT rule
  required final pulumi.Input<dynamic> protocol,

  /// Public IP Address for this NAT rule
  required final pulumi.Input<PublicIPAddressArmReference> publicIPAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendIPConfiguration':
          pulumi.Input.mapInputValue<
            IPConfigurationArmReference,
            Map<String, dynamic>
          >(backendIPConfiguration, (value) => value.toMap()),
      'backendPort': backendPort,
      'frontendPort': frontendPort,
      'protocol': protocol,
      'publicIPAddress':
          pulumi.Input.mapInputValue<
            PublicIPAddressArmReference,
            Map<String, dynamic>
          >(publicIPAddress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendIPConfiguration: pulumi.decodeObjectInput(
        map['backendIPConfiguration'],
        IPConfigurationArmReference.fromMap,
      ),
      backendPort: pulumi.decodeInput(map['backendPort'], pulumi.decodeInt),
      frontendPort: pulumi.decodeInput(map['frontendPort'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], (value) => value),
      publicIPAddress: pulumi.decodeObjectInput(
        map['publicIPAddress'],
        PublicIPAddressArmReference.fromMap,
      ),
    );
  }
}
