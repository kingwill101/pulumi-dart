// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the data scan execution.
class const GoogleCloudDataplexV1DataScanExecutionStatusResponse({
  /// The time when the latest DataScanJob ended.
  required final pulumi.Input<String> latestJobEndTime,

  /// The time when the latest DataScanJob started.
  required final pulumi.Input<String> latestJobStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'latestJobEndTime': latestJobEndTime,
      'latestJobStartTime': latestJobStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latestJobEndTime: pulumi.decodeInput(
        map['latestJobEndTime'],
        pulumi.decodeString,
      ),
      latestJobStartTime: pulumi.decodeInput(
        map['latestJobStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
