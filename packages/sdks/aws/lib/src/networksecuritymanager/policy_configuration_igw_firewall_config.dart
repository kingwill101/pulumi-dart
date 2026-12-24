// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_configuration_igw_firewall_config_subnet_connectivity_override.dart';

class const PolicyConfigurationIgwFirewallConfig({
  /// Default internet connectivity for subnets in scope, unless a `subnetConnectivityOverride` applies. Valid values: `flexible` (bidirectional for network interfaces with a public IP address, outbound-only for the others), `bidirectional`, `outbound-only`.
  required final pulumi.Input<String> defaultSubnetConnectivity,

  /// Ordered list of up to 4 overrides that apply a different connectivity to the subnets a scope selects. When a subnet matches more than one override, the first one applies. At most one override per connectivity type. See `subnetConnectivityOverride` below.
  final pulumi.Input<
    List<PolicyConfigurationIgwFirewallConfigSubnetConnectivityOverride>?
  >?
  subnetConnectivityOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultSubnetConnectivity': defaultSubnetConnectivity,
      'subnetConnectivityOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PolicyConfigurationIgwFirewallConfigSubnetConnectivityOverride
            >,
            List<Map<String, dynamic>>
          >(
            subnetConnectivityOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyConfigurationIgwFirewallConfigSubnetConnectivityOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultSubnetConnectivity: pulumi.decodeInput(
        map['defaultSubnetConnectivity'],
        pulumi.decodeString,
      ),
      subnetConnectivityOverrides: pulumi.decodeOptionalInput(
        map['subnetConnectivityOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyConfigurationIgwFirewallConfigSubnetConnectivityOverride
              .fromMap,
        ),
      ),
    );
  }
}
