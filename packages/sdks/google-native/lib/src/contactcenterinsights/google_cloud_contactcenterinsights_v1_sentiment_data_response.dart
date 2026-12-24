// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The data for a sentiment annotation.
class const GoogleCloudContactcenterinsightsV1SentimentDataResponse({
  /// A non-negative number from 0 to infinity which represents the abolute magnitude of sentiment regardless of score.
  required final pulumi.Input<double> magnitude,

  /// The sentiment score between -1.0 (negative) and 1.0 (positive).
  required final pulumi.Input<double> score,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'magnitude': magnitude, 'score': score};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      magnitude: pulumi.decodeInput(map['magnitude'], pulumi.decodeNumber),
      score: pulumi.decodeInput(map['score'], pulumi.decodeNumber),
    );
  }
}
