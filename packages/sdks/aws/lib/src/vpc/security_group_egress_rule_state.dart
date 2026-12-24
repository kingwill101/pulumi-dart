// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SecurityGroupEgressRule resources.
class const SecurityGroupEgressRuleState({
  /// ARN of the security group rule.
  final pulumi.Input<String?>? arn,

  /// Destination IPv4 CIDR range.
  final pulumi.Input<String?>? cidrIpv4,

  /// Destination IPv6 CIDR range.
  final pulumi.Input<String?>? cidrIpv6,

  /// Security group rule description.
  final pulumi.Input<String?>? description,

  /// Start of port range for the TCP and UDP protocols, or an ICMP/ICMPv6 type.
  final pulumi.Input<int?>? fromPort,

  /// IP protocol name or number. Use `-1` to specify all protocols. Note that if `ipProtocol` is set to `-1`, it translates to all protocols, all port ranges, and `fromPort` and `toPort` values should not be defined.
  final pulumi.Input<String?>? ipProtocol,

  /// ID of the destination prefix list.
  final pulumi.Input<String?>? prefixListId,

  /// Destination security group that is referenced in the rule.
  final pulumi.Input<String?>? referencedSecurityGroupId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the security group.
  final pulumi.Input<String?>? securityGroupId,

  /// ID of the security group rule.
  final pulumi.Input<String?>? securityGroupRuleId,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// End of port range for the TCP and UDP protocols, or an ICMP/ICMPv6 code.
  ///
  /// &gt; **Note** Although `cidrIpv4`, `cidrIpv6`, `prefixListId`, and `referencedSecurityGroupId` are all marked as optional, you *must* provide one of them in order to configure the destination of the traffic. The `fromPort` and `toPort` arguments are required unless `ipProtocol` is set to `-1` or `icmpv6`.
  final pulumi.Input<int?>? toPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cidrIpv4': ?cidrIpv4,
      'cidrIpv6': ?cidrIpv6,
      'description': ?description,
      'fromPort': ?fromPort,
      'ipProtocol': ?ipProtocol,
      'prefixListId': ?prefixListId,
      'referencedSecurityGroupId': ?referencedSecurityGroupId,
      'region': ?region,
      'securityGroupId': ?securityGroupId,
      'securityGroupRuleId': ?securityGroupRuleId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'toPort': ?toPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cidrIpv4: pulumi.decodeOptionalInput(
        map['cidrIpv4'],
        pulumi.decodeString,
      ),
      cidrIpv6: pulumi.decodeOptionalInput(
        map['cidrIpv6'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fromPort: pulumi.decodeOptionalInput(map['fromPort'], pulumi.decodeInt),
      ipProtocol: pulumi.decodeOptionalInput(
        map['ipProtocol'],
        pulumi.decodeString,
      ),
      prefixListId: pulumi.decodeOptionalInput(
        map['prefixListId'],
        pulumi.decodeString,
      ),
      referencedSecurityGroupId: pulumi.decodeOptionalInput(
        map['referencedSecurityGroupId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupId: pulumi.decodeOptionalInput(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
      securityGroupRuleId: pulumi.decodeOptionalInput(
        map['securityGroupRuleId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      toPort: pulumi.decodeOptionalInput(map['toPort'], pulumi.decodeInt),
    );
  }
}
