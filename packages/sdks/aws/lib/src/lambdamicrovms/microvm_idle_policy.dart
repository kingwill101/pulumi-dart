// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MicrovmIdlePolicy({
  /// Whether to automatically resume the MicroVM when it receives a request while suspended.
  required final pulumi.Input<bool> autoResumeEnabled,

  /// Number of seconds without traffic after which the MicroVM is suspended.
  required final pulumi.Input<int> maxIdleDurationSeconds,

  /// Number of seconds a MicroVM remains suspended before it is automatically terminated.
  required final pulumi.Input<int> suspendedDurationSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoResumeEnabled': autoResumeEnabled,
      'maxIdleDurationSeconds': maxIdleDurationSeconds,
      'suspendedDurationSeconds': suspendedDurationSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoResumeEnabled: pulumi.decodeInput(
        map['autoResumeEnabled'],
        pulumi.decodeBool,
      ),
      maxIdleDurationSeconds: pulumi.decodeInput(
        map['maxIdleDurationSeconds'],
        pulumi.decodeInt,
      ),
      suspendedDurationSeconds: pulumi.decodeInput(
        map['suspendedDurationSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
