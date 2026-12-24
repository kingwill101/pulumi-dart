// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AssessmentDelegation resources.
class const AssessmentDelegationState({
  /// Identifier for the assessment.
  final pulumi.Input<String?>? assessmentId,

  /// Comment describing the delegation request.
  final pulumi.Input<String?>? comment,

  /// Assessment control set name. This value is the control set name used during assessment creation (not the AWS-generated ID). The `_id` suffix on this attribute has been preserved to be consistent with the underlying AWS API.
  final pulumi.Input<String?>? controlSetId,

  /// Unique identifier for the delegation.
  final pulumi.Input<String?>? delegationId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role.
  final pulumi.Input<String?>? roleArn,

  /// Type of customer persona. For assessment delegation, type must always be `RESOURCE_OWNER`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? roleType,

  /// Status of the delegation.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentId': ?assessmentId,
      'comment': ?comment,
      'controlSetId': ?controlSetId,
      'delegationId': ?delegationId,
      'region': ?region,
      'roleArn': ?roleArn,
      'roleType': ?roleType,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentId: pulumi.decodeOptionalInput(
        map['assessmentId'],
        pulumi.decodeString,
      ),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      controlSetId: pulumi.decodeOptionalInput(
        map['controlSetId'],
        pulumi.decodeString,
      ),
      delegationId: pulumi.decodeOptionalInput(
        map['delegationId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      roleType: pulumi.decodeOptionalInput(
        map['roleType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
