// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Search job execution statistics.
class const ResultStatisticsResponse({
  /// The number of rows that were returned by the search job.
  required final pulumi.Input<int> ingestedRecords,

  /// Search job completion percentage.
  required final pulumi.Input<double> progress,

  /// Search job: Amount of scanned data.
  required final pulumi.Input<double> scannedGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingestedRecords': ingestedRecords,
      'progress': progress,
      'scannedGb': scannedGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingestedRecords: pulumi.decodeInput(
        map['ingestedRecords'],
        pulumi.decodeInt,
      ),
      progress: pulumi.decodeInput(map['progress'], pulumi.decodeNumber),
      scannedGb: pulumi.decodeInput(map['scannedGb'], pulumi.decodeNumber),
    );
  }
}
