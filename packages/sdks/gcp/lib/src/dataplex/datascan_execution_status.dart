// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatascanExecutionStatus({
  /// (Output)
  /// The time when the latest DataScanJob ended.
  final pulumi.Input<String?>? latestJobEndTime,

  /// (Output)
  /// The time when the latest DataScanJob started.
  final pulumi.Input<String?>? latestJobStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'latestJobEndTime': ?latestJobEndTime,
      'latestJobStartTime': ?latestJobStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latestJobEndTime: pulumi.decodeOptionalInput(
        map['latestJobEndTime'],
        pulumi.decodeString,
      ),
      latestJobStartTime: pulumi.decodeOptionalInput(
        map['latestJobStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
