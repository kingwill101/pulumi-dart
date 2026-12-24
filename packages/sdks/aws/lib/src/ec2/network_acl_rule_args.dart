// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_network_acl_rule_network_acl_rule_args_doc}
/// The set of arguments for NetworkAclRule.
/// {@endtemplate}
/// {@macro pulumi_ec2_network_acl_rule_network_acl_rule_args_doc}
class const NetworkAclRuleArgs({
  /// Network range to allow or deny, in CIDR notation (for example 172.16.0.0/24 ).
  final pulumi.Input<String?>? cidrBlock,

  /// Whether this is an egress rule (rule is applied to traffic leaving the subnet). Default `false`.
  final pulumi.Input<bool?>? egress,

  /// From port to match.
  final pulumi.Input<int?>? fromPort,

  /// ICMP protocol: The ICMP code. Required if specifying ICMP for the protocol. E.g., -1
  final pulumi.Input<int?>? icmpCode,

  /// ICMP protocol: The ICMP type. Required if specifying ICMP for the protocol. E.g., -1
  final pulumi.Input<int?>? icmpType,

  /// IPv6 CIDR block to allow or deny.
  final pulumi.Input<String?>? ipv6CidrBlock,

  /// ID of the network ACL.
  required final pulumi.Input<String> networkAclId,

  /// Protocol. A value of -1 means all protocols.
  required final pulumi.Input<String> protocol,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether to allow or deny the traffic that matches the rule. Accepted values: `allow` | `deny`
  required final pulumi.Input<String> ruleAction,

  /// Rule number for the entry (for example, 100). ACL entries are processed in ascending order by rule number.
  required final pulumi.Input<int> ruleNumber,

  /// To port to match.
  ///
  /// &gt; **NOTE:** If the value of `protocol` is `-1` or `all`, the `fromPort` and `toPort` values will be ignored and the rule will apply to all ports.
  ///
  /// &gt; **NOTE:** If the value of `icmpType` is `-1` (which results in a wildcard ICMP type), the `icmpCode` must also be set to `-1` (wildcard ICMP code).
  ///
  /// &gt; Note: For more information on ICMP types and codes, see here: https://www.iana.org/assignments/icmp-parameters/icmp-parameters.xhtml
  final pulumi.Input<int?>? toPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlock': ?cidrBlock,
      'egress': ?egress,
      'fromPort': ?fromPort,
      'icmpCode': ?icmpCode,
      'icmpType': ?icmpType,
      'ipv6CidrBlock': ?ipv6CidrBlock,
      'networkAclId': networkAclId,
      'protocol': protocol,
      'region': ?region,
      'ruleAction': ruleAction,
      'ruleNumber': ruleNumber,
      'toPort': ?toPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlock: pulumi.decodeOptionalInput(
        map['cidrBlock'],
        pulumi.decodeString,
      ),
      egress: pulumi.decodeOptionalInput(map['egress'], pulumi.decodeBool),
      fromPort: pulumi.decodeOptionalInput(map['fromPort'], pulumi.decodeInt),
      icmpCode: pulumi.decodeOptionalInput(map['icmpCode'], pulumi.decodeInt),
      icmpType: pulumi.decodeOptionalInput(map['icmpType'], pulumi.decodeInt),
      ipv6CidrBlock: pulumi.decodeOptionalInput(
        map['ipv6CidrBlock'],
        pulumi.decodeString,
      ),
      networkAclId: pulumi.decodeInput(
        map['networkAclId'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleAction: pulumi.decodeInput(map['ruleAction'], pulumi.decodeString),
      ruleNumber: pulumi.decodeInput(map['ruleNumber'], pulumi.decodeInt),
      toPort: pulumi.decodeOptionalInput(map['toPort'], pulumi.decodeInt),
    );
  }
}
