// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationSchedulerConfiguration({
  /// Maximum concurrent job runs on this application. Valid range is `1` to `1000`. Defaults to `15`.
  final pulumi.Input<int?>? maxConcurrentRuns,

  /// Maximum duration in minutes for the job in QUEUED state. Valid range is from `15` to `720`. Defaults to `360`.
  final pulumi.Input<int?>? queueTimeoutMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxConcurrentRuns': ?maxConcurrentRuns,
      'queueTimeoutMinutes': ?queueTimeoutMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxConcurrentRuns: pulumi.decodeOptionalInput(
        map['maxConcurrentRuns'],
        pulumi.decodeInt,
      ),
      queueTimeoutMinutes: pulumi.decodeOptionalInput(
        map['queueTimeoutMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
