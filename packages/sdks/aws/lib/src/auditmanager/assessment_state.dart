// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assessment_assessment_reports_destination.dart';
import 'assessment_role.dart';
import 'assessment_roles_all.dart';
import 'assessment_scope.dart';

/// Input properties used for looking up and filtering Assessment resources.
class const AssessmentState({
  /// ARN of the assessment.
  final pulumi.Input<String?>? arn,

  /// Assessment report storage destination configuration. See `assessmentReportsDestination` below.
  final pulumi.Input<AssessmentAssessmentReportsDestination?>?
  assessmentReportsDestination,

  /// Description of the assessment.
  final pulumi.Input<String?>? description,

  /// Unique identifier of the framework the assessment will be created from.
  final pulumi.Input<String?>? frameworkId,

  /// Name of the assessment.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of roles for the assessment. See `roles` below.
  final pulumi.Input<List<AssessmentRole>?>? roles,

  /// Complete list of all roles with access to the assessment. This includes both roles explicitly configured via the `roles` block, and any roles which have access to all Audit Manager assessments by default.
  final pulumi.Input<List<AssessmentRolesAll>?>? rolesAlls,

  /// Amazon Web Services accounts and services that are in scope for the assessment. See `scope` below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<AssessmentScope?>? scope,

  /// Status of the assessment. Valid values are `ACTIVE` and `INACTIVE`.
  final pulumi.Input<String?>? status,

  /// A map of tags to assign to the assessment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'assessmentReportsDestination':
          ?pulumi.Input.mapOptionalInputValue<
            AssessmentAssessmentReportsDestination,
            Map<String, dynamic>
          >(assessmentReportsDestination, (value) => value.toMap()),
      'description': ?description,
      'frameworkId': ?frameworkId,
      'name': ?name,
      'region': ?region,
      'roles':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssessmentRole>,
            List<Map<String, dynamic>>
          >(
            roles,
            (value) =>
                pulumi.Input.encodeList<AssessmentRole, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'rolesAlls':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssessmentRolesAll>,
            List<Map<String, dynamic>>
          >(
            rolesAlls,
            (value) =>
                pulumi.Input.encodeList<
                  AssessmentRolesAll,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            AssessmentScope,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      assessmentReportsDestination: pulumi.decodeOptionalObjectInput(
        map['assessmentReportsDestination'],
        AssessmentAssessmentReportsDestination.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      frameworkId: pulumi.decodeOptionalInput(
        map['frameworkId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeObjectList(value, AssessmentRole.fromMap),
      ),
      rolesAlls: pulumi.decodeOptionalInput(
        map['rolesAlls'],
        (value) => pulumi.decodeObjectList(value, AssessmentRolesAll.fromMap),
      ),
      scope: pulumi.decodeOptionalObjectInput(
        map['scope'],
        AssessmentScope.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
