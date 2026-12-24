// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'next_generation_firewall_virtual_network_local_rulestack_destination_nat_backend_config.dart';
import 'next_generation_firewall_virtual_network_local_rulestack_destination_nat_frontend_config.dart';

class const NextGenerationFirewallVirtualNetworkLocalRulestackDestinationNat({
  /// A `backendConfig` block as defined above.
  final pulumi.Input<
    NextGenerationFirewallVirtualNetworkLocalRulestackDestinationNatBackendConfig?
  >?
  backendConfig,

  /// A `frontendConfig` block as defined below.
  final pulumi.Input<
    NextGenerationFirewallVirtualNetworkLocalRulestackDestinationNatFrontendConfig?
  >?
  frontendConfig,

  /// The name which should be used for this Destination NAT.
  required final pulumi.Input<String> name,

  /// The Protocol for this Destination NAT configuration. Possible values include `TCP` and `UDP`.
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NextGenerationFirewallVirtualNetworkLocalRulestackDestinationNatBackendConfig,
            Map<String, dynamic>
          >(backendConfig, (value) => value.toMap()),
      'frontendConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NextGenerationFirewallVirtualNetworkLocalRulestackDestinationNatFrontendConfig,
            Map<String, dynamic>
          >(frontendConfig, (value) => value.toMap()),
      'name': name,
      'protocol': protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendConfig: pulumi.decodeOptionalObjectInput(
        map['backendConfig'],
        NextGenerationFirewallVirtualNetworkLocalRulestackDestinationNatBackendConfig
            .fromMap,
      ),
      frontendConfig: pulumi.decodeOptionalObjectInput(
        map['frontendConfig'],
        NextGenerationFirewallVirtualNetworkLocalRulestackDestinationNatFrontendConfig
            .fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
    );
  }
}
