// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For display only. Metadata associated with a specific load balancer backend.
class const LoadBalancerBackendResponseNetworkmanagementV1beta1({
  /// Name of a Compute Engine instance or network endpoint.
  required final pulumi.Input<String> displayName,

  /// A list of firewall rule URIs allowing probes from health check IP ranges.
  required final pulumi.Input<List<String>> healthCheckAllowingFirewallRules,

  /// A list of firewall rule URIs blocking probes from health check IP ranges.
  required final pulumi.Input<List<String>> healthCheckBlockingFirewallRules,

  /// State of the health check firewall configuration.
  required final pulumi.Input<String> healthCheckFirewallState,

  /// URI of a Compute Engine instance or network endpoint.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'healthCheckAllowingFirewallRules': healthCheckAllowingFirewallRules,
      'healthCheckBlockingFirewallRules': healthCheckBlockingFirewallRules,
      'healthCheckFirewallState': healthCheckFirewallState,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      healthCheckAllowingFirewallRules: pulumi.decodeInput(
        map['healthCheckAllowingFirewallRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      healthCheckBlockingFirewallRules: pulumi.decodeInput(
        map['healthCheckBlockingFirewallRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      healthCheckFirewallState: pulumi.decodeInput(
        map['healthCheckFirewallState'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
