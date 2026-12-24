// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assessment_status.dart';

/// {@template pulumi_securitycenter_assessment_assessment_args_doc}
/// The set of arguments for Assessment.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_assessment_assessment_args_doc}
class const AssessmentArgs({
  /// A map of additional data to associate with the assessment.
  final pulumi.Input<Map<String, String>?>? additionalData,

  /// The ID of the security Assessment policy to apply to this resource. Changing this forces a new security Assessment to be created.
  required final pulumi.Input<String> assessmentPolicyId,

  /// A `status` block as defined below.
  required final pulumi.Input<AssessmentStatus> status,

  /// The ID of the target resource. Changing this forces a new security Assessment to be created.
  required final pulumi.Input<String> targetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalData': ?additionalData,
      'assessmentPolicyId': assessmentPolicyId,
      'status':
          pulumi.Input.mapInputValue<AssessmentStatus, Map<String, dynamic>>(
            status,
            (value) => value.toMap(),
          ),
      'targetResourceId': targetResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalData: pulumi.decodeOptionalInput(
        map['additionalData'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      assessmentPolicyId: pulumi.decodeInput(
        map['assessmentPolicyId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeObjectInput(map['status'], AssessmentStatus.fromMap),
      targetResourceId: pulumi.decodeInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
