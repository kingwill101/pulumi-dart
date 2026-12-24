// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Wait statistics gathered during query batch execution
class WaitStatisticsResponse {
  /// Total no. of waits
  final pulumi.Input<double?>? waitCount;

  /// Total wait time in millisecond(s)
  final pulumi.Input<double?>? waitTimeMs;

  /// Type of the Wait
  final pulumi.Input<String?>? waitType;

  /// Creates a new [WaitStatisticsResponse].
  /// [waitCount] Total no. of waits
  /// [waitTimeMs] Total wait time in millisecond(s)
  /// [waitType] Type of the Wait
  new({this.waitCount, pulumi.Input<double?>? waitTimeMs, this.waitType})
    : waitTimeMs = waitTimeMs ?? pulumi.Input.fromValue(0);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'waitCount': ?waitCount,
      'waitTimeMs': ?waitTimeMs,
      'waitType': ?waitType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      waitCount: pulumi.decodeOptionalInput(
        map['waitCount'],
        pulumi.decodeNumber,
      ),
      waitTimeMs: pulumi.decodeOptionalInput(
        map['waitTimeMs'],
        pulumi.decodeNumber,
      ),
      waitType: pulumi.decodeOptionalInput(
        map['waitType'],
        pulumi.decodeString,
      ),
    );
  }
}
