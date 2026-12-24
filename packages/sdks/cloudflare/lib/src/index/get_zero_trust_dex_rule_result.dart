// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dex_rule_targeted_test.dart';

/// Result data returned by getZeroTrustDexRule.
class const GetZeroTrustDexRuleResult({
  /// Unique identifier linked to an account.
  final String? accountId,
  final String? createdAt,
  final String? description,

  /// API Resource UUID tag.
  final String? id,
  final String? match,
  final String? name,

  /// API Resource UUID tag.
  final String? ruleId,
  final List<GetZeroTrustDexRuleTargetedTest>? targetedTests,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'id': ?id,
      'match': ?match,
      'name': ?name,
      'ruleId': ?ruleId,
      'targetedTests': ?switch (targetedTests) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDexRuleTargetedTest,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      match: pulumi.decodeOptional(map['match'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ruleId: pulumi.decodeOptional(map['ruleId'], pulumi.decodeString),
      targetedTests: pulumi.decodeOptional(
        map['targetedTests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDexRuleTargetedTest.fromMap,
        ),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
