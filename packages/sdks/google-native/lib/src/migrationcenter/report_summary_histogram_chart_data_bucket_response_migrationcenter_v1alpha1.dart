// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A histogram bucket with a lower and upper bound, and a count of items with a field value between those bounds. The lower bound is inclusive and the upper bound is exclusive. Lower bound may be -infinity and upper bound may be infinity.
class const ReportSummaryHistogramChartDataBucketResponseMigrationcenterV1alpha1({
  /// Count of items in the bucket.
  required final pulumi.Input<String> count,

  /// Lower bound - inclusive.
  required final pulumi.Input<String> lowerBound,

  /// Upper bound - exclusive.
  required final pulumi.Input<String> upperBound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'lowerBound': lowerBound,
      'upperBound': upperBound,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeString),
      lowerBound: pulumi.decodeInput(map['lowerBound'], pulumi.decodeString),
      upperBound: pulumi.decodeInput(map['upperBound'], pulumi.decodeString),
    );
  }
}
