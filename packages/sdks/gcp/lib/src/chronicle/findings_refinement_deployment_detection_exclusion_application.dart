// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FindingsRefinementDeploymentDetectionExclusionApplication({
  /// The CuratedRuleSets this detection exclusion applies to.
  /// Format:
  /// projects/{project}/locations/{location}/instances/{instance}/curatedRuleSetCategories/{category}/curatedRuleSets/{rule_set}
  final pulumi.Input<List<String>?>? curatedRuleSets,

  /// The CuratedRules this detection exclusion applies to.
  /// Format:
  /// projects/{project}/locations/{location}/instances/{instance}/curatedRules/{rule}
  final pulumi.Input<List<String>?>? curatedRules,

  /// (Output)
  /// The deleted CuratedRuleSets this detection exclusion applies to.
  /// Indicates to the customer that the detection exclusion no longer applies
  /// to the rule sets, so the detection exclusion should be updated.
  /// Format:
  /// projects/{project}/locations/{location}/instances/{instance}/curatedRuleSetCategories/{category}/curatedRuleSets/{rule_set}
  final pulumi.Input<List<String>?>? deletedCuratedRuleSets,

  /// The Rules this detection exclusion applies to.
  /// Format:
  /// projects/{project}/locations/{location}/instances/{instance}/rules/{rule}
  final pulumi.Input<List<String>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'curatedRuleSets': ?curatedRuleSets,
      'curatedRules': ?curatedRules,
      'deletedCuratedRuleSets': ?deletedCuratedRuleSets,
      'rules': ?rules,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      curatedRuleSets: pulumi.decodeOptionalInput(
        map['curatedRuleSets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      curatedRules: pulumi.decodeOptionalInput(
        map['curatedRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletedCuratedRuleSets: pulumi.decodeOptionalInput(
        map['deletedCuratedRuleSets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
