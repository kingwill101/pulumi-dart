// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DataQualityColumnResult provides a more detailed, per-column view of the results.
class const GoogleCloudDataplexV1DataQualityColumnResultResponse({
  /// The column specified in the DataQualityRule.
  required final pulumi.Input<String> column,

  /// The column-level data quality score for this data scan job if and only if the 'column' field is set.The score ranges between between 0, 100 (up to two decimal points).
  required final pulumi.Input<double> score,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'column': column, 'score': score};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      column: pulumi.decodeInput(map['column'], pulumi.decodeString),
      score: pulumi.decodeInput(map['score'], pulumi.decodeNumber),
    );
  }
}
