// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dex_rule_targeted_test.dart';

/// Input properties used for looking up and filtering ZeroTrustDexRule resources.
class const ZeroTrustDexRuleState({
  /// Unique identifier linked to an account.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<String?>? description,

  /// The wirefilter expression to match.
  final pulumi.Input<String?>? match,

  /// The name of the Rule.
  final pulumi.Input<String?>? name,
  final pulumi.Input<List<ZeroTrustDexRuleTargetedTest>?>? targetedTests,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'match': ?match,
      'name': ?name,
      'targetedTests':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDexRuleTargetedTest>,
            List<Map<String, dynamic>>
          >(
            targetedTests,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDexRuleTargetedTest,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      match: pulumi.decodeOptionalInput(map['match'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      targetedTests: pulumi.decodeOptionalInput(
        map['targetedTests'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDexRuleTargetedTest.fromMap,
        ),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
