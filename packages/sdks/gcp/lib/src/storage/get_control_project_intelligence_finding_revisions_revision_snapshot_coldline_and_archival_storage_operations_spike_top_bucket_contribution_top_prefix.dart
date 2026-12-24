// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetControlProjectIntelligenceFindingRevisionsRevisionSnapshotColdlineAndArchivalStorageOperationsSpikeTopBucketContributionTopPrefix({
  /// The percentage increase for this prefix.
  required final pulumi.Input<double> percentageIncrease,

  /// The prefix string.
  required final pulumi.Input<String> prefix,

  /// The number of throttled requests for this prefix.
  required final pulumi.Input<String> throttledRequests,

  /// The total egress bytes for this prefix.
  required final pulumi.Input<String> totalEgressBytes,

  /// The total operations count for this prefix.
  required final pulumi.Input<String> totalOperationsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percentageIncrease': percentageIncrease,
      'prefix': prefix,
      'throttledRequests': throttledRequests,
      'totalEgressBytes': totalEgressBytes,
      'totalOperationsCount': totalOperationsCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentageIncrease: pulumi.decodeInput(
        map['percentageIncrease'],
        pulumi.decodeNumber,
      ),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      throttledRequests: pulumi.decodeInput(
        map['throttledRequests'],
        pulumi.decodeString,
      ),
      totalEgressBytes: pulumi.decodeInput(
        map['totalEgressBytes'],
        pulumi.decodeString,
      ),
      totalOperationsCount: pulumi.decodeInput(
        map['totalOperationsCount'],
        pulumi.decodeString,
      ),
    );
  }
}
