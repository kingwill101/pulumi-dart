// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'next_generation_firewall_virtual_network_strata_cloud_manager_destination_nat_backend_config.dart';
import 'next_generation_firewall_virtual_network_strata_cloud_manager_destination_nat_frontend_config.dart';

class const NextGenerationFirewallVirtualNetworkStrataCloudManagerDestinationNat({
  /// One or more `backendConfig` block as defined below.
  final pulumi.Input<
    NextGenerationFirewallVirtualNetworkStrataCloudManagerDestinationNatBackendConfig?
  >?
  backendConfig,

  /// One or more `frontendConfig` block as defined below.
  final pulumi.Input<
    NextGenerationFirewallVirtualNetworkStrataCloudManagerDestinationNatFrontendConfig?
  >?
  frontendConfig,

  /// The name which should be used for this NAT.
  required final pulumi.Input<String> name,

  /// The protocol used for this Destination NAT. Possible values include `TCP` and `UDP`.
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NextGenerationFirewallVirtualNetworkStrataCloudManagerDestinationNatBackendConfig,
            Map<String, dynamic>
          >(backendConfig, (value) => value.toMap()),
      'frontendConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NextGenerationFirewallVirtualNetworkStrataCloudManagerDestinationNatFrontendConfig,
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
        NextGenerationFirewallVirtualNetworkStrataCloudManagerDestinationNatBackendConfig
            .fromMap,
      ),
      frontendConfig: pulumi.decodeOptionalObjectInput(
        map['frontendConfig'],
        NextGenerationFirewallVirtualNetworkStrataCloudManagerDestinationNatFrontendConfig
            .fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
    );
  }
}
