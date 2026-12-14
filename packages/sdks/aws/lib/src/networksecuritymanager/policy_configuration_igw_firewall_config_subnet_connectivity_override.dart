// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class PolicyConfigurationIgwFirewallConfigSubnetConnectivityOverride {
  /// Connectivity to apply to the selected subnets. Valid values: `flexible`, `bidirectional`, `outbound-only`, `exclude`.
  final pulumi.Input<String> connectivityType;
  /// List with the ARN of the scope that selects the subnets. The service currently accepts exactly one scope ARN. The scope must have `specializedScopeType` set to `IGW_FIREWALL_SUBNET_CONNECTIVITY_OVERRIDE`.
  final pulumi.Input<List<String>> scopeArns;

  /// Creates a new [PolicyConfigurationIgwFirewallConfigSubnetConnectivityOverride].
  /// [connectivityType] Connectivity to apply to the selected subnets. Valid values: `flexible`, `bidirectional`, `outbound-only`, `exclude`.
  /// [scopeArns] List with the ARN of the scope that selects the subnets. The service currently accepts exactly one scope ARN. The scope must have `specializedScopeType` set to `IGW_FIREWALL_SUBNET_CONNECTIVITY_OVERRIDE`.
  const PolicyConfigurationIgwFirewallConfigSubnetConnectivityOverride({
    required this.connectivityType,
    required this.scopeArns,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectivityType': connectivityType,
      'scopeArns': scopeArns,
    };
  }

  factory PolicyConfigurationIgwFirewallConfigSubnetConnectivityOverride.fromMap(Map<String, dynamic> map) {
    return PolicyConfigurationIgwFirewallConfigSubnetConnectivityOverride(
      connectivityType: pulumi.Input.fromValue(map['connectivityType'] as String),
      scopeArns: pulumi.Input.fromValue((map['scopeArns'] as List).cast<String>()),
    );
  }
}
