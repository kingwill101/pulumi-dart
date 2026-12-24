// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dex_rules_result_rule_targeted_test.dart';

class const GetZeroTrustDexRulesResultRule({
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<String> description,

  /// API Resource UUID tag.
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> match,
  required final pulumi.Input<String> name,
  required final pulumi.Input<List<GetZeroTrustDexRulesResultRuleTargetedTest>>
  targetedTests,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'description': description,
      'id': id,
      'match': match,
      'name': name,
      'targetedTests':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDexRulesResultRuleTargetedTest>,
            List<Map<String, dynamic>>
          >(
            targetedTests,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDexRulesResultRuleTargetedTest,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      match: pulumi.decodeInput(map['match'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      targetedTests: pulumi.decodeInput(
        map['targetedTests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDexRulesResultRuleTargetedTest.fromMap,
        ),
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
