// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration.dart';

/// Queuing parameters for the requested deferred capacity.
class const QueuingPolicy({
  /// Relative deadline for waiting for capacity.
  final pulumi.Input<Duration?>? validUntilDuration,

  /// Absolute deadline for waiting for capacity in RFC3339 text format.
  final pulumi.Input<String?>? validUntilTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'validUntilDuration':
          ?pulumi.Input.mapOptionalInputValue<Duration, Map<String, dynamic>>(
            validUntilDuration,
            (value) => value.toMap(),
          ),
      'validUntilTime': ?validUntilTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      validUntilDuration: pulumi.decodeOptionalObjectInput(
        map['validUntilDuration'],
        Duration.fromMap,
      ),
      validUntilTime: pulumi.decodeOptionalInput(
        map['validUntilTime'],
        pulumi.decodeString,
      ),
    );
  }
}
