// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReportSummaryGroupFindingAssetAggregateStatStorageBytesHistogramBucket({
  /// (Output)
  /// Count of items in the bucket.
  final pulumi.Input<String?>? count,

  /// (Output)
  /// Lower bound - inclusive.
  final pulumi.Input<String?>? lowerBound,

  /// (Output)
  /// Upper bound - exclusive.
  final pulumi.Input<String?>? upperBound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'lowerBound': ?lowerBound,
      'upperBound': ?upperBound,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeString),
      lowerBound: pulumi.decodeOptionalInput(
        map['lowerBound'],
        pulumi.decodeString,
      ),
      upperBound: pulumi.decodeOptionalInput(
        map['upperBound'],
        pulumi.decodeString,
      ),
    );
  }
}
