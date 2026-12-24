// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'next_generation_firewall_virtual_hub_strata_cloud_manager_destination_nat_backend_config.dart';
import 'next_generation_firewall_virtual_hub_strata_cloud_manager_destination_nat_frontend_config.dart';

class const NextGenerationFirewallVirtualHubStrataCloudManagerDestinationNat({
  /// One or more `backendConfig` block as defined below.
  final pulumi.Input<
    NextGenerationFirewallVirtualHubStrataCloudManagerDestinationNatBackendConfig?
  >?
  backendConfig,

  /// One or more `frontendConfig` block as defined below.
  final pulumi.Input<
    NextGenerationFirewallVirtualHubStrataCloudManagerDestinationNatFrontendConfig?
  >?
  frontendConfig,

  /// The name which should be used for this Destination NAT rule.
  required final pulumi.Input<String> name,

  /// The protocol used for this Destination NAT. Possible values include `TCP` and `UDP`.
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NextGenerationFirewallVirtualHubStrataCloudManagerDestinationNatBackendConfig,
            Map<String, dynamic>
          >(backendConfig, (value) => value.toMap()),
      'frontendConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NextGenerationFirewallVirtualHubStrataCloudManagerDestinationNatFrontendConfig,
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
        NextGenerationFirewallVirtualHubStrataCloudManagerDestinationNatBackendConfig
            .fromMap,
      ),
      frontendConfig: pulumi.decodeOptionalObjectInput(
        map['frontendConfig'],
        NextGenerationFirewallVirtualHubStrataCloudManagerDestinationNatFrontendConfig
            .fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
    );
  }
}
