// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallOutboundRule({
  /// The action to take for traffic matching this rule.
  /// This may be one of "allow" or "deny". If not specified, defaults to "allow".
  final pulumi.Input<String?>? action,

  /// An array of strings containing the IPv4
  /// addresses, IPv6 addresses, IPv4 CIDRs, and/or IPv6 CIDRs to which the
  /// outbound traffic will be allowed.
  final pulumi.Input<List<String>?>? destinationAddresses,

  /// An array containing the IDs of
  /// the Droplets to which the outbound traffic will be allowed.
  final pulumi.Input<List<int>?>? destinationDropletIds,

  /// An array containing the IDs of
  /// the Kubernetes clusters to which the outbound traffic will be allowed.
  final pulumi.Input<List<String>?>? destinationKubernetesIds,

  /// An array containing the IDs
  /// of the Load Balancers to which the outbound traffic will be allowed.
  final pulumi.Input<List<String>?>? destinationLoadBalancerUids,

  /// An array containing the names of Tags
  /// corresponding to groups of Droplets to which the outbound traffic will
  /// be allowed.
  final pulumi.Input<List<String>?>? destinationTags,

  /// The ports on which traffic will be allowed
  /// specified as a string containing a single port, a range (e.g. "8000-9000"),
  /// or "1-65535" to open all ports for a protocol. Required for when protocol is
  /// `tcp` or `udp`.
  final pulumi.Input<String?>? portRange,

  /// The type of traffic to be allowed.
  /// This may be one of "tcp", "udp", or "icmp".
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'destinationAddresses': ?destinationAddresses,
      'destinationDropletIds': ?destinationDropletIds,
      'destinationKubernetesIds': ?destinationKubernetesIds,
      'destinationLoadBalancerUids': ?destinationLoadBalancerUids,
      'destinationTags': ?destinationTags,
      'portRange': ?portRange,
      'protocol': protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      destinationAddresses: pulumi.decodeOptionalInput(
        map['destinationAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationDropletIds: pulumi.decodeOptionalInput(
        map['destinationDropletIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      destinationKubernetesIds: pulumi.decodeOptionalInput(
        map['destinationKubernetesIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationLoadBalancerUids: pulumi.decodeOptionalInput(
        map['destinationLoadBalancerUids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationTags: pulumi.decodeOptionalInput(
        map['destinationTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      portRange: pulumi.decodeOptionalInput(
        map['portRange'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
    );
  }
}
