// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resolver_rule_target_ip.dart';

/// Result data returned by getResolverRule.
class const GetResolverRuleResult({
  /// ARN for the resolver rule.
  final String? arn,
  final String? domainName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// When a rule is shared with another AWS account, the account ID of the account that the rule is shared with.
  final String? ownerId,
  final String? region,
  final String? resolverEndpointId,
  final String? resolverRuleId,
  final String? ruleType,

  /// Whether the rules is shared and, if so, whether the current account is sharing the rule with another account, or another account is sharing the rule with the current account.
  /// Values are `NOT_SHARED`, `SHARED_BY_ME` or `SHARED_WITH_ME`
  final String? shareStatus,

  /// Map of tags assigned to the resolver rule.
  final Map<String, String>? tags,

  /// List of configurations for target IP addresses. Only applicable for `FORWARD` rules. See `targetIps` below for details.
  final List<GetResolverRuleTargetIp>? targetIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'domainName': ?domainName,
      'id': ?id,
      'name': ?name,
      'ownerId': ?ownerId,
      'region': ?region,
      'resolverEndpointId': ?resolverEndpointId,
      'resolverRuleId': ?resolverRuleId,
      'ruleType': ?ruleType,
      'shareStatus': ?shareStatus,
      'tags': ?tags,
      'targetIps': ?switch (targetIps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResolverRuleTargetIp,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resolverEndpointId: pulumi.decodeOptional(
        map['resolverEndpointId'],
        pulumi.decodeString,
      ),
      resolverRuleId: pulumi.decodeOptional(
        map['resolverRuleId'],
        pulumi.decodeString,
      ),
      ruleType: pulumi.decodeOptional(map['ruleType'], pulumi.decodeString),
      shareStatus: pulumi.decodeOptional(
        map['shareStatus'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetIps: pulumi.decodeOptional(
        map['targetIps'],
        (value) =>
            pulumi.decodeObjectList(value, GetResolverRuleTargetIp.fromMap),
      ),
    );
  }
}
