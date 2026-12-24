// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assessment_rule_sample_rule.dart';
import 'assessment_rule_schedule_info.dart';

/// {@template pulumi_contactcenterinsights_assessment_rule_assessment_rule_args_doc}
/// The set of arguments for AssessmentRule.
/// {@endtemplate}
/// {@macro pulumi_contactcenterinsights_assessment_rule_assessment_rule_args_doc}
class const AssessmentRuleArgs({
  /// If true, apply this rule to conversations. Otherwise, this rule is
  /// inactive.
  final pulumi.Input<bool?>? active,

  /// A unique ID for the new AssessmentRule. This ID will become the final
  /// component of the AssessmentRule's resource name. If no ID is specified,
  /// a server-generated ID will be used.
  /// This value should be 4-64 characters and must match the regular
  /// expression `^[A-Za-z0-9]{4,64}$`.
  final pulumi.Input<String?>? assessmentRuleId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Display Name of the assessment rule.
  final pulumi.Input<String?>? displayName,

  /// Location of the resource.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Message for sampling conversations.
  /// Structure is documented below.
  final pulumi.Input<AssessmentRuleSampleRule?>? sampleRule,

  /// Message for schedule info.
  /// Structure is documented below.
  final pulumi.Input<AssessmentRuleScheduleInfo?>? scheduleInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'assessmentRuleId': ?assessmentRuleId,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'location': location,
      'project': ?project,
      'sampleRule':
          ?pulumi.Input.mapOptionalInputValue<
            AssessmentRuleSampleRule,
            Map<String, dynamic>
          >(sampleRule, (value) => value.toMap()),
      'scheduleInfo':
          ?pulumi.Input.mapOptionalInputValue<
            AssessmentRuleScheduleInfo,
            Map<String, dynamic>
          >(scheduleInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      assessmentRuleId: pulumi.decodeOptionalInput(
        map['assessmentRuleId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sampleRule: pulumi.decodeOptionalObjectInput(
        map['sampleRule'],
        AssessmentRuleSampleRule.fromMap,
      ),
      scheduleInfo: pulumi.decodeOptionalObjectInput(
        map['scheduleInfo'],
        AssessmentRuleScheduleInfo.fromMap,
      ),
    );
  }
}
