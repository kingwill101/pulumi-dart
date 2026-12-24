// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QaQuestionTuningMetadata({
  /// A list of any applicable data validation warnings about the question's
  /// feedback labels.
  final pulumi.Input<List<String>?>? datasetValidationWarnings,

  /// Total number of valid labels provided for the question at the time of
  /// tuining.
  final pulumi.Input<String?>? totalValidLabelCount,

  /// Error status of the tuning operation for the question. Will only be set
  /// if the tuning operation failed.
  final pulumi.Input<String?>? tuningError,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetValidationWarnings': ?datasetValidationWarnings,
      'totalValidLabelCount': ?totalValidLabelCount,
      'tuningError': ?tuningError,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetValidationWarnings: pulumi.decodeOptionalInput(
        map['datasetValidationWarnings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      totalValidLabelCount: pulumi.decodeOptionalInput(
        map['totalValidLabelCount'],
        pulumi.decodeString,
      ),
      tuningError: pulumi.decodeOptionalInput(
        map['tuningError'],
        pulumi.decodeString,
      ),
    );
  }
}
