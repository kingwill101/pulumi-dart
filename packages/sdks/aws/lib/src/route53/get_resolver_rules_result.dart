// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getResolverRules.
class const GetResolverRulesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? nameRegex,
  final String? ownerId,
  final String? region,
  final String? resolverEndpointId,

  /// IDs of the matched resolver rules.
  final List<String>? resolverRuleIds,
  final String? ruleType,
  final String? shareStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'nameRegex': ?nameRegex,
      'ownerId': ?ownerId,
      'region': ?region,
      'resolverEndpointId': ?resolverEndpointId,
      'resolverRuleIds': ?resolverRuleIds,
      'ruleType': ?ruleType,
      'shareStatus': ?shareStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      nameRegex: pulumi.decodeOptional(map['nameRegex'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resolverEndpointId: pulumi.decodeOptional(
        map['resolverEndpointId'],
        pulumi.decodeString,
      ),
      resolverRuleIds: pulumi.decodeOptional(
        map['resolverRuleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ruleType: pulumi.decodeOptional(map['ruleType'], pulumi.decodeString),
      shareStatus: pulumi.decodeOptional(
        map['shareStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
