// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inbound_rule_status_response.dart';
import 'ipconfiguration_arm_reference_response.dart';
import 'public_ipaddress_arm_reference_response.dart';

/// Inbound rule properties - extends InboundNATRuleProperties with additional status tracking
class const InboundRulePropertiesResponse({
  /// IP configuration for the target backend.
  required final pulumi.Input<IPConfigurationArmReferenceResponse>
  backendIPConfiguration,

  /// backend Port for the inbound rule
  required final pulumi.Input<int> backendPort,

  /// Frontend Port for the inbound rule
  required final pulumi.Input<int> frontendPort,

  /// Protocol for the NAT rule
  required final pulumi.Input<String> protocol,

  /// Provisioning state of the inbound rule
  required final pulumi.Input<String> provisioningState,

  /// Public IP Address for this NAT rule
  required final pulumi.Input<PublicIPAddressArmReferenceResponse>
  publicIPAddress,

  /// The observed state of Inbound Rule
  required final pulumi.Input<InboundRuleStatusResponse> status,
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
      'provisioningState': provisioningState,
      'publicIPAddress':
          pulumi.Input.mapInputValue<
            PublicIPAddressArmReferenceResponse,
            Map<String, dynamic>
          >(publicIPAddress, (value) => value.toMap()),
      'status':
          pulumi.Input.mapInputValue<
            InboundRuleStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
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
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIPAddress: pulumi.decodeObjectInput(
        map['publicIPAddress'],
        PublicIPAddressArmReferenceResponse.fromMap,
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        InboundRuleStatusResponse.fromMap,
      ),
    );
  }
}
