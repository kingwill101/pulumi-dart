// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Background data download activity object
class const ServerEndpointBackgroundDataDownloadActivityResponse({
  /// Running count of bytes downloaded
  required final pulumi.Input<double> downloadedBytes,

  /// Progress percentage
  required final pulumi.Input<int> percentProgress,

  /// Timestamp when the operation started
  required final pulumi.Input<String> startedTimestamp,

  /// Timestamp when properties were updated
  required final pulumi.Input<String> timestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'downloadedBytes': downloadedBytes,
      'percentProgress': percentProgress,
      'startedTimestamp': startedTimestamp,
      'timestamp': timestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      downloadedBytes: pulumi.decodeInput(
        map['downloadedBytes'],
        pulumi.decodeNumber,
      ),
      percentProgress: pulumi.decodeInput(
        map['percentProgress'],
        pulumi.decodeInt,
      ),
      startedTimestamp: pulumi.decodeInput(
        map['startedTimestamp'],
        pulumi.decodeString,
      ),
      timestamp: pulumi.decodeInput(map['timestamp'], pulumi.decodeString),
    );
  }
}
