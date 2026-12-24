// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assessment_assessment_reports_destination.dart';
import 'assessment_role.dart';
import 'assessment_scope.dart';

/// {@template pulumi_auditmanager_assessment_assessment_args_doc}
/// The set of arguments for Assessment.
/// {@endtemplate}
/// {@macro pulumi_auditmanager_assessment_assessment_args_doc}
class const AssessmentArgs({
  /// Assessment report storage destination configuration. See `assessmentReportsDestination` below.
  final pulumi.Input<AssessmentAssessmentReportsDestination?>?
  assessmentReportsDestination,

  /// Description of the assessment.
  final pulumi.Input<String?>? description,

  /// Unique identifier of the framework the assessment will be created from.
  required final pulumi.Input<String> frameworkId,

  /// Name of the assessment.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of roles for the assessment. See `roles` below.
  required final pulumi.Input<List<AssessmentRole>> roles,

  /// Amazon Web Services accounts and services that are in scope for the assessment. See `scope` below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<AssessmentScope?>? scope,

  /// A map of tags to assign to the assessment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentReportsDestination':
          ?pulumi.Input.mapOptionalInputValue<
            AssessmentAssessmentReportsDestination,
            Map<String, dynamic>
          >(assessmentReportsDestination, (value) => value.toMap()),
      'description': ?description,
      'frameworkId': frameworkId,
      'name': ?name,
      'region': ?region,
      'roles':
          pulumi.Input.mapInputValue<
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
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            AssessmentScope,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentReportsDestination: pulumi.decodeOptionalObjectInput(
        map['assessmentReportsDestination'],
        AssessmentAssessmentReportsDestination.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      frameworkId: pulumi.decodeInput(map['frameworkId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roles: pulumi.decodeInput(
        map['roles'],
        (value) => pulumi.decodeObjectList(value, AssessmentRole.fromMap),
      ),
      scope: pulumi.decodeOptionalObjectInput(
        map['scope'],
        AssessmentScope.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
