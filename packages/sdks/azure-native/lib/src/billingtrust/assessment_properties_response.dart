// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// The properties of an Assessment resource
class const AssessmentPropertiesResponse({
  /// The name of the assessment template whose rules will be evaluated (e.g. 'Edu'). Immutable after creation.
  required final pulumi.Input<String> assessmentType,

  /// Error information when evaluationState is failed
  required final pulumi.Input<ErrorDetailResponse> error,

  /// The aggregated evaluation state of all active rules within this assessment
  required final pulumi.Input<String> evaluationState,

  /// The next scheduled re-evaluation of this assessment. Only present when one or more rules in this assessment have a configured recurrence.
  required final pulumi.Input<String> nextEvaluation,

  /// The provisioning state of the resource
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentType': assessmentType,
      'error':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'evaluationState': evaluationState,
      'nextEvaluation': nextEvaluation,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentType: pulumi.decodeInput(
        map['assessmentType'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeObjectInput(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      evaluationState: pulumi.decodeInput(
        map['evaluationState'],
        pulumi.decodeString,
      ),
      nextEvaluation: pulumi.decodeInput(
        map['nextEvaluation'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
