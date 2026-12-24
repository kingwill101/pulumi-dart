// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assessment_status.dart';

/// Input properties used for looking up and filtering Assessment resources.
class const AssessmentState({
  /// A map of additional data to associate with the assessment.
  final pulumi.Input<Map<String, String>?>? additionalData,

  /// The ID of the security Assessment policy to apply to this resource. Changing this forces a new security Assessment to be created.
  final pulumi.Input<String?>? assessmentPolicyId,

  /// A `status` block as defined below.
  final pulumi.Input<AssessmentStatus?>? status,

  /// The ID of the target resource. Changing this forces a new security Assessment to be created.
  final pulumi.Input<String?>? targetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalData': ?additionalData,
      'assessmentPolicyId': ?assessmentPolicyId,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            AssessmentStatus,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'targetResourceId': ?targetResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalData: pulumi.decodeOptionalInput(
        map['additionalData'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      assessmentPolicyId: pulumi.decodeOptionalInput(
        map['assessmentPolicyId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        AssessmentStatus.fromMap,
      ),
      targetResourceId: pulumi.decodeOptionalInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
