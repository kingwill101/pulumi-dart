// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of an assessment.
class const HeterogeneousAssessmentPropertiesResponse({
  /// Arm id of partner assessments.
  final pulumi.Input<List<String>?>? assessmentArmIds,

  /// Azure location for assessment.
  required final pulumi.Input<String> azureLocation,

  /// Confidence rating in percentage.
  required final pulumi.Input<double> confidenceRatingInPercentage,

  /// Timestamp for the last successfully calculated summary for the assessment.
  required final pulumi.Input<String> lastCalculatedOn,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Schema version.
  required final pulumi.Input<String> schemaVersion,

  /// Sizing criterion for assessment.
  required final pulumi.Input<String> sizingCriterion,

  /// Whether assessment is in valid state and all machines have been assessed.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentArmIds': ?assessmentArmIds,
      'azureLocation': azureLocation,
      'confidenceRatingInPercentage': confidenceRatingInPercentage,
      'lastCalculatedOn': lastCalculatedOn,
      'provisioningState': provisioningState,
      'schemaVersion': schemaVersion,
      'sizingCriterion': sizingCriterion,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentArmIds: pulumi.decodeOptionalInput(
        map['assessmentArmIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureLocation: pulumi.decodeInput(
        map['azureLocation'],
        pulumi.decodeString,
      ),
      confidenceRatingInPercentage: pulumi.decodeInput(
        map['confidenceRatingInPercentage'],
        pulumi.decodeNumber,
      ),
      lastCalculatedOn: pulumi.decodeInput(
        map['lastCalculatedOn'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      schemaVersion: pulumi.decodeInput(
        map['schemaVersion'],
        pulumi.decodeString,
      ),
      sizingCriterion: pulumi.decodeInput(
        map['sizingCriterion'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
