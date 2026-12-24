// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallInboundRule({
  /// The action to take for traffic matching this rule.
  /// This may be one of "allow" or "deny". If not specified, defaults to "allow".
  final pulumi.Input<String?>? action,

  /// The ports on which traffic will be allowed
  /// specified as a string containing a single port, a range (e.g. "8000-9000"),
  /// or "1-65535" to open all ports for a protocol. Required for when protocol is
  /// `tcp` or `udp`.
  final pulumi.Input<String?>? portRange,

  /// The type of traffic to be allowed.
  /// This may be one of "tcp", "udp", or "icmp".
  required final pulumi.Input<String> protocol,

  /// An array of strings containing the IPv4
  /// addresses, IPv6 addresses, IPv4 CIDRs, and/or IPv6 CIDRs from which the
  /// inbound traffic will be accepted.
  final pulumi.Input<List<String>?>? sourceAddresses,

  /// An array containing the IDs of
  /// the Droplets from which the inbound traffic will be accepted.
  final pulumi.Input<List<int>?>? sourceDropletIds,

  /// An array containing the IDs of
  /// the Kubernetes clusters from which the inbound traffic will be accepted.
  final pulumi.Input<List<String>?>? sourceKubernetesIds,

  /// An array containing the IDs
  /// of the Load Balancers from which the inbound traffic will be accepted.
  final pulumi.Input<List<String>?>? sourceLoadBalancerUids,

  /// An array containing the names of Tags
  /// corresponding to groups of Droplets from which the inbound traffic
  /// will be accepted.
  final pulumi.Input<List<String>?>? sourceTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'portRange': ?portRange,
      'protocol': protocol,
      'sourceAddresses': ?sourceAddresses,
      'sourceDropletIds': ?sourceDropletIds,
      'sourceKubernetesIds': ?sourceKubernetesIds,
      'sourceLoadBalancerUids': ?sourceLoadBalancerUids,
      'sourceTags': ?sourceTags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      portRange: pulumi.decodeOptionalInput(
        map['portRange'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      sourceAddresses: pulumi.decodeOptionalInput(
        map['sourceAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceDropletIds: pulumi.decodeOptionalInput(
        map['sourceDropletIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      sourceKubernetesIds: pulumi.decodeOptionalInput(
        map['sourceKubernetesIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceLoadBalancerUids: pulumi.decodeOptionalInput(
        map['sourceLoadBalancerUids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceTags: pulumi.decodeOptionalInput(
        map['sourceTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
