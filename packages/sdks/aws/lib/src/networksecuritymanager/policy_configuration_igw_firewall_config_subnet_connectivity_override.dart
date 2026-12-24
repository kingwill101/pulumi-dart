// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyConfigurationIgwFirewallConfigSubnetConnectivityOverride({
  /// Connectivity to apply to the selected subnets. Valid values: `flexible`, `bidirectional`, `outbound-only`, `exclude`.
  required final pulumi.Input<String> connectivityType,

  /// List with the ARN of the scope that selects the subnets. The service currently accepts exactly one scope ARN. The scope must have `specializedScopeType` set to `IGW_FIREWALL_SUBNET_CONNECTIVITY_OVERRIDE`.
  required final pulumi.Input<List<String>> scopeArns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectivityType': connectivityType,
      'scopeArns': scopeArns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectivityType: pulumi.decodeInput(
        map['connectivityType'],
        pulumi.decodeString,
      ),
      scopeArns: pulumi.decodeInput(
        map['scopeArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
