// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The definition of a prediction grade.
class const PredictionResponseGrades({
  /// Name of the grade.
  final pulumi.Input<String?>? gradeName,

  /// Maximum score threshold.
  final pulumi.Input<int?>? maxScoreThreshold,

  /// Minimum score threshold.
  final pulumi.Input<int?>? minScoreThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gradeName': ?gradeName,
      'maxScoreThreshold': ?maxScoreThreshold,
      'minScoreThreshold': ?minScoreThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gradeName: pulumi.decodeOptionalInput(
        map['gradeName'],
        pulumi.decodeString,
      ),
      maxScoreThreshold: pulumi.decodeOptionalInput(
        map['maxScoreThreshold'],
        pulumi.decodeInt,
      ),
      minScoreThreshold: pulumi.decodeOptionalInput(
        map['minScoreThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
