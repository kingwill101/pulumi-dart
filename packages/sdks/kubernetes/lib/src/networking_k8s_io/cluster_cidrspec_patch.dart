// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/node_selector_patch.dart';

/// ClusterCIDRSpec defines the desired state of ClusterCIDR.
class const ClusterCIDRSpecPatch({
  /// IPv4 defines an IPv4 IP block in CIDR notation(e.g. "10.0.0.0/8"). At least one of IPv4 and IPv6 must be specified. This field is immutable.
  final pulumi.Input<String?>? ipv4,

  /// IPv6 defines an IPv6 IP block in CIDR notation(e.g. "2001:db8::/64"). At least one of IPv4 and IPv6 must be specified. This field is immutable.
  final pulumi.Input<String?>? ipv6,

  /// NodeSelector defines which nodes the config is applicable to. An empty or nil NodeSelector selects all nodes. This field is immutable.
  final pulumi.Input<NodeSelectorPatch?>? nodeSelector,

  /// PerNodeHostBits defines the number of host bits to be configured per node. A subnet mask determines how much of the address is used for network bits and host bits. For example an IPv4 address of 192.168.0.0/24, splits the address into 24 bits for the network portion and 8 bits for the host portion. To allocate 256 IPs, set this field to 8 (a /24 mask for IPv4 or a /120 for IPv6). Minimum value is 4 (16 IPs). This field is immutable.
  final pulumi.Input<int?>? perNodeHostBits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv4': ?ipv4,
      'ipv6': ?ipv6,
      'nodeSelector':
          ?pulumi.Input.mapOptionalInputValue<
            NodeSelectorPatch,
            Map<String, dynamic>
          >(nodeSelector, (value) => value.toMap()),
      'perNodeHostBits': ?perNodeHostBits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4: pulumi.decodeOptionalInput(map['ipv4'], pulumi.decodeString),
      ipv6: pulumi.decodeOptionalInput(map['ipv6'], pulumi.decodeString),
      nodeSelector: pulumi.decodeOptionalObjectInput(
        map['nodeSelector'],
        NodeSelectorPatch.fromMap,
      ),
      perNodeHostBits: pulumi.decodeOptionalInput(
        map['perNodeHostBits'],
        pulumi.decodeInt,
      ),
    );
  }
}
