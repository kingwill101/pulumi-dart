// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipconfiguration_arm_reference_response.dart';
import 'public_ipaddress_arm_reference_response.dart';

/// Inbound nat rule properties
class const InboundNATRulePropertiesResponse({
  /// IP configuration for the target backend.
  required final pulumi.Input<IPConfigurationArmReferenceResponse>
  backendIPConfiguration,

  /// backend Port for the inbound rule
  required final pulumi.Input<int> backendPort,

  /// Frontend Port for the inbound rule
  required final pulumi.Input<int> frontendPort,

  /// Protocol for the NAT rule
  required final pulumi.Input<String> protocol,

  /// Public IP Address for this NAT rule
  required final pulumi.Input<PublicIPAddressArmReferenceResponse>
  publicIPAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendIPConfiguration':
          pulumi.Input.mapInputValue<
            IPConfigurationArmReferenceResponse,
            Map<String, dynamic>
          >(backendIPConfiguration, (value) => value.toMap()),
      'backendPort': backendPort,
      'frontendPort': frontendPort,
      'protocol': protocol,
      'publicIPAddress':
          pulumi.Input.mapInputValue<
            PublicIPAddressArmReferenceResponse,
            Map<String, dynamic>
          >(publicIPAddress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendIPConfiguration: pulumi.decodeObjectInput(
        map['backendIPConfiguration'],
        IPConfigurationArmReferenceResponse.fromMap,
      ),
      backendPort: pulumi.decodeInput(map['backendPort'], pulumi.decodeInt),
      frontendPort: pulumi.decodeInput(map['frontendPort'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      publicIPAddress: pulumi.decodeObjectInput(
        map['publicIPAddress'],
        PublicIPAddressArmReferenceResponse.fromMap,
      ),
    );
  }
}
