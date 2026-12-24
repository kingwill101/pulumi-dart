// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SecurityGroupRule resources.
class const SecurityGroupRuleState({
  /// List of CIDR blocks. Cannot be specified with `sourceSecurityGroupId` or `self`.
  final pulumi.Input<List<String>?>? cidrBlocks,

  /// Description of the rule.
  final pulumi.Input<String?>? description,

  /// Start port (or ICMP type number if protocol is "icmp" or "icmpv6").
  final pulumi.Input<int?>? fromPort,

  /// List of IPv6 CIDR blocks. Cannot be specified with `sourceSecurityGroupId` or `self`.
  final pulumi.Input<List<String>?>? ipv6CidrBlocks,

  /// List of Prefix List IDs.
  final pulumi.Input<List<String>?>? prefixListIds,

  /// Protocol. If not icmp, icmpv6, tcp, udp, or all use the [protocol number](https://www.iana.org/assignments/protocol-numbers/protocol-numbers.xhtml)
  final pulumi.Input<dynamic>? protocol,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// &gt; **Note** Although `cidrBlocks`, `ipv6CidrBlocks`, `prefixListIds`, and `sourceSecurityGroupId` are all marked as optional, you _must_ provide one of them in order to configure the source of the traffic.
  final pulumi.Input<String?>? region,

  /// Security group to apply this rule to.
  final pulumi.Input<String?>? securityGroupId,

  /// If the `aws.ec2.SecurityGroupRule` resource has a single source or destination then this is the AWS Security Group Rule resource ID. Otherwise it is empty.
  final pulumi.Input<String?>? securityGroupRuleId,

  /// Whether the security group itself will be added as a source to this ingress rule. Cannot be specified with `cidrBlocks`, `ipv6CidrBlocks`, or `sourceSecurityGroupId`.
  final pulumi.Input<bool?>? self,

  /// Security group ID to allow access to/from, depending on the `type`. Cannot be specified with `cidrBlocks`, `ipv6CidrBlocks`, or `self`.
  final pulumi.Input<String?>? sourceSecurityGroupId,

  /// End port (or ICMP code if protocol is "icmp").
  final pulumi.Input<int?>? toPort,

  /// Type of rule being created. Valid options are `ingress` (inbound)
  /// or `egress` (outbound).
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlocks': ?cidrBlocks,
      'description': ?description,
      'fromPort': ?fromPort,
      'ipv6CidrBlocks': ?ipv6CidrBlocks,
      'prefixListIds': ?prefixListIds,
      'protocol': ?protocol,
      'region': ?region,
      'securityGroupId': ?securityGroupId,
      'securityGroupRuleId': ?securityGroupRuleId,
      'self': ?self,
      'sourceSecurityGroupId': ?sourceSecurityGroupId,
      'toPort': ?toPort,
      'type': ?type,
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
      fromPort: pulumi.decodeOptionalInput(map['fromPort'], pulumi.decodeInt),
      ipv6CidrBlocks: pulumi.decodeOptionalInput(
        map['ipv6CidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prefixListIds: pulumi.decodeOptionalInput(
        map['prefixListIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupId: pulumi.decodeOptionalInput(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
      securityGroupRuleId: pulumi.decodeOptionalInput(
        map['securityGroupRuleId'],
        pulumi.decodeString,
      ),
      self: pulumi.decodeOptionalInput(map['self'], pulumi.decodeBool),
      sourceSecurityGroupId: pulumi.decodeOptionalInput(
        map['sourceSecurityGroupId'],
        pulumi.decodeString,
      ),
      toPort: pulumi.decodeOptionalInput(map['toPort'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
