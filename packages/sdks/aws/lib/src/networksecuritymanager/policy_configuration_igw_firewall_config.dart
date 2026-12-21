// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'policy_configuration_igw_firewall_config_subnet_connectivity_override.dart';

class PolicyConfigurationIgwFirewallConfig {
  /// Default internet connectivity for subnets in scope, unless a `subnetConnectivityOverride` applies. Valid values: `flexible` (bidirectional for network interfaces with a public IP address, outbound-only for the others), `bidirectional`, `outbound-only`.
  final pulumi.Input<String> defaultSubnetConnectivity;
  /// Ordered list of up to 4 overrides that apply a different connectivity to the subnets a scope selects. When a subnet matches more than one override, the first one applies. At most one override per connectivity type. See `subnetConnectivityOverride` below.
  final pulumi.Input<List<PolicyConfigurationIgwFirewallConfigSubnetConnectivityOverride>?>? subnetConnectivityOverrides;

  /// Creates a new [PolicyConfigurationIgwFirewallConfig].
  /// [defaultSubnetConnectivity] Default internet connectivity for subnets in scope, unless a `subnetConnectivityOverride` applies. Valid values: `flexible` (bidirectional for network interfaces with a public IP address, outbound-only for the others), `bidirectional`, `outbound-only`.
  /// [subnetConnectivityOverrides] Ordered list of up to 4 overrides that apply a different connectivity to the subnets a scope selects. When a subnet matches more than one override, the first one applies. At most one override per connectivity type. See `subnetConnectivityOverride` below.
  const PolicyConfigurationIgwFirewallConfig({
    required this.defaultSubnetConnectivity,
    this.subnetConnectivityOverrides,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultSubnetConnectivity': defaultSubnetConnectivity,
      'subnetConnectivityOverrides': ?pulumi.Input.mapOptionalInputValue<List<PolicyConfigurationIgwFirewallConfigSubnetConnectivityOverride>, List<Map<String, dynamic>>>(subnetConnectivityOverrides, (value) => pulumi.Input.encodeList<PolicyConfigurationIgwFirewallConfigSubnetConnectivityOverride, Map<String, dynamic>>(value, (value) => value.toMap())),
    };
  }

  factory PolicyConfigurationIgwFirewallConfig.fromMap(Map<String, dynamic> map) {
    return PolicyConfigurationIgwFirewallConfig(
      defaultSubnetConnectivity: pulumi.Input.fromValue(map['defaultSubnetConnectivity'] as String),
      subnetConnectivityOverrides: (() { final guardedValue = map['subnetConnectivityOverrides']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<PolicyConfigurationIgwFirewallConfigSubnetConnectivityOverride>(guardedValue, (value) => PolicyConfigurationIgwFirewallConfigSubnetConnectivityOverride.fromMap((value as Map).cast<String, dynamic>()))); })(),
    );
  }
}
