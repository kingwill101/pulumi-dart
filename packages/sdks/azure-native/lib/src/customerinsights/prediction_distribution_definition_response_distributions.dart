// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The definition of a prediction distribution.
class const PredictionDistributionDefinitionResponseDistributions({
  /// Number of negatives.
  final pulumi.Input<double?>? negatives,

  /// Number of negatives above threshold.
  final pulumi.Input<double?>? negativesAboveThreshold,

  /// Number of positives.
  final pulumi.Input<double?>? positives,

  /// Number of positives above threshold.
  final pulumi.Input<double?>? positivesAboveThreshold,

  /// Score threshold.
  final pulumi.Input<int?>? scoreThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'negatives': ?negatives,
      'negativesAboveThreshold': ?negativesAboveThreshold,
      'positives': ?positives,
      'positivesAboveThreshold': ?positivesAboveThreshold,
      'scoreThreshold': ?scoreThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      negatives: pulumi.decodeOptionalInput(
        map['negatives'],
        pulumi.decodeNumber,
      ),
      negativesAboveThreshold: pulumi.decodeOptionalInput(
        map['negativesAboveThreshold'],
        pulumi.decodeNumber,
      ),
      positives: pulumi.decodeOptionalInput(
        map['positives'],
        pulumi.decodeNumber,
      ),
      positivesAboveThreshold: pulumi.decodeOptionalInput(
        map['positivesAboveThreshold'],
        pulumi.decodeNumber,
      ),
      scoreThreshold: pulumi.decodeOptionalInput(
        map['scoreThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
