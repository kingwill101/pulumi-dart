// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Broker Diagnostic Self check properties
class SelfCheckResponse {
  /// The self check interval.
  final pulumi.Input<int?>? intervalSeconds;

  /// The toggle to enable/disable self check.
  final pulumi.Input<String?>? mode;

  /// The timeout for self check.
  final pulumi.Input<int?>? timeoutSeconds;

  /// Creates a new [SelfCheckResponse].
  /// [intervalSeconds] The self check interval.
  /// [mode] The toggle to enable/disable self check.
  /// [timeoutSeconds] The timeout for self check.
  new({
    pulumi.Input<int?>? intervalSeconds,
    pulumi.Input<String?>? mode,
    pulumi.Input<int?>? timeoutSeconds,
  }) : intervalSeconds = intervalSeconds ?? pulumi.Input.fromValue(30),
       mode = mode ?? pulumi.Input.fromValue('Enabled'),
       timeoutSeconds = timeoutSeconds ?? pulumi.Input.fromValue(15);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intervalSeconds': ?intervalSeconds,
      'mode': ?mode,
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intervalSeconds: pulumi.decodeOptionalInput(
        map['intervalSeconds'],
        pulumi.decodeInt,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
