// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_source_rule_set.dart';

class const AutomationSource({
  /// Type of data that will trigger this automation. Must be one of `Alerts`, `Assessments`, `AssessmentsSnapshot`, `RegulatoryComplianceAssessment`, `RegulatoryComplianceAssessmentSnapshot`, `SecureScoreControls`, `SecureScoreControlsSnapshot`, `SecureScores`, `SecureScoresSnapshot`, `SubAssessments` or `SubAssessmentsSnapshot`. Note. assessments are also referred to as recommendations
  required final pulumi.Input<String> eventSource,

  /// A set of rules which evaluate upon event and data interception. This is defined in one or more `ruleSet` blocks as defined below.
  ///
  /// &gt; **Note:** When multiple `ruleSet` block are provided, a logical 'OR' is applied to the evaluation of them.
  final pulumi.Input<List<AutomationSourceRuleSet>?>? ruleSets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventSource': eventSource,
      'ruleSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationSourceRuleSet>,
            List<Map<String, dynamic>>
          >(
            ruleSets,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationSourceRuleSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventSource: pulumi.decodeInput(map['eventSource'], pulumi.decodeString),
      ruleSets: pulumi.decodeOptionalInput(
        map['ruleSets'],
        (value) =>
            pulumi.decodeObjectList(value, AutomationSourceRuleSet.fromMap),
      ),
    );
  }
}
