// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Progress metrics definition
class const ProgressMetricsResponse({
  /// The completed datapoint count.
  required final pulumi.Input<double> completedDatapointCount,

  /// The time of last successful incremental data refresh in UTC.
  required final pulumi.Input<String> incrementalDataLastRefreshDateTime,

  /// The skipped datapoint count.
  required final pulumi.Input<double> skippedDatapointCount,

  /// The total datapoint count.
  required final pulumi.Input<double> totalDatapointCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completedDatapointCount': completedDatapointCount,
      'incrementalDataLastRefreshDateTime': incrementalDataLastRefreshDateTime,
      'skippedDatapointCount': skippedDatapointCount,
      'totalDatapointCount': totalDatapointCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completedDatapointCount: pulumi.decodeInput(
        map['completedDatapointCount'],
        pulumi.decodeNumber,
      ),
      incrementalDataLastRefreshDateTime: pulumi.decodeInput(
        map['incrementalDataLastRefreshDateTime'],
        pulumi.decodeString,
      ),
      skippedDatapointCount: pulumi.decodeInput(
        map['skippedDatapointCount'],
        pulumi.decodeNumber,
      ),
      totalDatapointCount: pulumi.decodeInput(
        map['totalDatapointCount'],
        pulumi.decodeNumber,
      ),
    );
  }
}
