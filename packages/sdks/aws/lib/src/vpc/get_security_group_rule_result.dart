// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_group_rule_filter.dart';

/// Result data returned by getSecurityGroupRule.
class const GetSecurityGroupRuleResult({
  /// ARN of the security group rule.
  final String? arn,

  /// Destination IPv4 CIDR range.
  final String? cidrIpv4,

  /// Destination IPv6 CIDR range.
  final String? cidrIpv6,

  /// Security group rule description.
  final String? description,
  final List<GetSecurityGroupRuleFilter>? filters,

  /// Start of port range for the TCP and UDP protocols, or an ICMP/ICMPv6 type.
  final int? fromPort,
  final String? id,

  /// IP protocol name or number. Use `-1` to specify all protocols.
  final String? ipProtocol,

  /// Whether the security group rule is an outbound rule.
  final bool? isEgress,

  /// ID of the destination prefix list.
  final String? prefixListId,

  /// Destination security group that is referenced in the rule.
  final String? referencedSecurityGroupId,
  final String? region,

  /// ID of the security group.
  final String? securityGroupId,
  final String? securityGroupRuleId,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,

  /// End of port range for the TCP and UDP protocols, or an ICMP/ICMPv6 code.
  final int? toPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cidrIpv4': ?cidrIpv4,
      'cidrIpv6': ?cidrIpv6,
      'description': ?description,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSecurityGroupRuleFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'fromPort': ?fromPort,
      'id': ?id,
      'ipProtocol': ?ipProtocol,
      'isEgress': ?isEgress,
      'prefixListId': ?prefixListId,
      'referencedSecurityGroupId': ?referencedSecurityGroupId,
      'region': ?region,
      'securityGroupId': ?securityGroupId,
      'securityGroupRuleId': ?securityGroupRuleId,
      'tags': ?tags,
      'toPort': ?toPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      cidrIpv4: pulumi.decodeOptional(map['cidrIpv4'], pulumi.decodeString),
      cidrIpv6: pulumi.decodeOptional(map['cidrIpv6'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetSecurityGroupRuleFilter.fromMap),
      ),
      fromPort: pulumi.decodeOptional(map['fromPort'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipProtocol: pulumi.decodeOptional(map['ipProtocol'], pulumi.decodeString),
      isEgress: pulumi.decodeOptional(map['isEgress'], pulumi.decodeBool),
      prefixListId: pulumi.decodeOptional(
        map['prefixListId'],
        pulumi.decodeString,
      ),
      referencedSecurityGroupId: pulumi.decodeOptional(
        map['referencedSecurityGroupId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityGroupId: pulumi.decodeOptional(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
      securityGroupRuleId: pulumi.decodeOptional(
        map['securityGroupRuleId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      toPort: pulumi.decodeOptional(map['toPort'], pulumi.decodeInt),
    );
  }
}
