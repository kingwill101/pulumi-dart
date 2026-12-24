// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_auditmanager_assessment_delegation_assessment_delegation_args_doc}
/// The set of arguments for AssessmentDelegation.
/// {@endtemplate}
/// {@macro pulumi_auditmanager_assessment_delegation_assessment_delegation_args_doc}
class const AssessmentDelegationArgs({
  /// Identifier for the assessment.
  required final pulumi.Input<String> assessmentId,

  /// Comment describing the delegation request.
  final pulumi.Input<String?>? comment,

  /// Assessment control set name. This value is the control set name used during assessment creation (not the AWS-generated ID). The `_id` suffix on this attribute has been preserved to be consistent with the underlying AWS API.
  required final pulumi.Input<String> controlSetId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role.
  required final pulumi.Input<String> roleArn,

  /// Type of customer persona. For assessment delegation, type must always be `RESOURCE_OWNER`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> roleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentId': assessmentId,
      'comment': ?comment,
      'controlSetId': controlSetId,
      'region': ?region,
      'roleArn': roleArn,
      'roleType': roleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentId: pulumi.decodeInput(
        map['assessmentId'],
        pulumi.decodeString,
      ),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      controlSetId: pulumi.decodeInput(
        map['controlSetId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      roleType: pulumi.decodeInput(map['roleType'], pulumi.decodeString),
    );
  }
}
