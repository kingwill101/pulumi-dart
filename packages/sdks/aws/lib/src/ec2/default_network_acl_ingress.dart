// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DefaultNetworkAclIngress({
  /// The action to take.
  required final pulumi.Input<String> action,

  /// The CIDR block to match. This must be a valid network mask.
  final pulumi.Input<String?>? cidrBlock,

  /// The from port to match.
  required final pulumi.Input<int> fromPort,

  /// The ICMP type code to be used. Default 0.
  final pulumi.Input<int?>? icmpCode,

  /// The ICMP type to be used. Default 0.
  final pulumi.Input<int?>? icmpType,

  /// The IPv6 CIDR block.
  ///
  /// &gt; For more information on ICMP types and codes, see [Internet Control Message Protocol (ICMP) Parameters](https://www.iana.org/assignments/icmp-parameters/icmp-parameters.xhtml).
  final pulumi.Input<String?>? ipv6CidrBlock,

  /// The protocol to match. If using the -1 'all' protocol, you must specify a from and to port of 0.
  required final pulumi.Input<String> protocol,

  /// The rule number. Used for ordering.
  required final pulumi.Input<int> ruleNo,

  /// The to port to match.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<int> toPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'cidrBlock': ?cidrBlock,
      'fromPort': fromPort,
      'icmpCode': ?icmpCode,
      'icmpType': ?icmpType,
      'ipv6CidrBlock': ?ipv6CidrBlock,
      'protocol': protocol,
      'ruleNo': ruleNo,
      'toPort': toPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      cidrBlock: pulumi.decodeOptionalInput(
        map['cidrBlock'],
        pulumi.decodeString,
      ),
      fromPort: pulumi.decodeInput(map['fromPort'], pulumi.decodeInt),
      icmpCode: pulumi.decodeOptionalInput(map['icmpCode'], pulumi.decodeInt),
      icmpType: pulumi.decodeOptionalInput(map['icmpType'], pulumi.decodeInt),
      ipv6CidrBlock: pulumi.decodeOptionalInput(
        map['ipv6CidrBlock'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      ruleNo: pulumi.decodeInput(map['ruleNo'], pulumi.decodeInt),
      toPort: pulumi.decodeInput(map['toPort'], pulumi.decodeInt),
    );
  }
}
