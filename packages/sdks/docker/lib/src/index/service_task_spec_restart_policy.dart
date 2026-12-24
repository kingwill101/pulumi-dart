// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTaskSpecRestartPolicy({
  /// Condition for restart
  final pulumi.Input<String?>? condition,

  /// Delay between restart attempts (ms|s|m|h)
  final pulumi.Input<String?>? delay,

  /// Maximum attempts to restart a given container before giving up (default value is `0`, which is ignored)
  final pulumi.Input<int?>? maxAttempts,

  /// The time window used to evaluate the restart policy (default value is `0`, which is unbounded) (ms|s|m|h)
  final pulumi.Input<String?>? window,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': ?condition,
      'delay': ?delay,
      'maxAttempts': ?maxAttempts,
      'window': ?window,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      delay: pulumi.decodeOptionalInput(map['delay'], pulumi.decodeString),
      maxAttempts: pulumi.decodeOptionalInput(
        map['maxAttempts'],
        pulumi.decodeInt,
      ),
      window: pulumi.decodeOptionalInput(map['window'], pulumi.decodeString),
    );
  }
}
