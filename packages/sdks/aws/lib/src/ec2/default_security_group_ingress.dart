// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DefaultSecurityGroupIngress({
  /// List of CIDR blocks.
  final pulumi.Input<List<String>?>? cidrBlocks,

  /// Description of the security group.
  final pulumi.Input<String?>? description,

  /// Start port (or ICMP type number if protocol is `icmp`)
  required final pulumi.Input<int> fromPort,

  /// List of IPv6 CIDR blocks.
  final pulumi.Input<List<String>?>? ipv6CidrBlocks,

  /// List of prefix list IDs (for allowing access to VPC endpoints)
  final pulumi.Input<List<String>?>? prefixListIds,

  /// Protocol. If you select a protocol of "-1" (semantically equivalent to `all`, which is not a valid value here), you must specify a `fromPort` and `toPort` equal to `0`. If not `icmp`, `tcp`, `udp`, or `-1` use the [protocol number](https://www.iana.org/assignments/protocol-numbers/protocol-numbers.xhtml).
  required final pulumi.Input<String> protocol,

  /// List of security groups. A group name can be used relative to the default VPC. Otherwise, group ID.
  final pulumi.Input<List<String>?>? securityGroups,

  /// Whether the security group itself will be added as a source to this egress rule.
  final pulumi.Input<bool?>? self,

  /// End range port (or ICMP code if protocol is `icmp`).
  required final pulumi.Input<int> toPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlocks': ?cidrBlocks,
      'description': ?description,
      'fromPort': fromPort,
      'ipv6CidrBlocks': ?ipv6CidrBlocks,
      'prefixListIds': ?prefixListIds,
      'protocol': protocol,
      'securityGroups': ?securityGroups,
      'self': ?self,
      'toPort': toPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlocks: pulumi.decodeOptionalInput(
        map['cidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fromPort: pulumi.decodeInput(map['fromPort'], pulumi.decodeInt),
      ipv6CidrBlocks: pulumi.decodeOptionalInput(
        map['ipv6CidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prefixListIds: pulumi.decodeOptionalInput(
        map['prefixListIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      self: pulumi.decodeOptionalInput(map['self'], pulumi.decodeBool),
      toPort: pulumi.decodeInput(map['toPort'], pulumi.decodeInt),
    );
  }
}
