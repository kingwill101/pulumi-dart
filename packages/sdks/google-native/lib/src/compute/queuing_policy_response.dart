// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_response.dart';

/// Queuing parameters for the requested deferred capacity.
class const QueuingPolicyResponse({
  /// Relative deadline for waiting for capacity.
  required final pulumi.Input<DurationResponse> validUntilDuration,

  /// Absolute deadline for waiting for capacity in RFC3339 text format.
  required final pulumi.Input<String> validUntilTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'validUntilDuration':
          pulumi.Input.mapInputValue<DurationResponse, Map<String, dynamic>>(
            validUntilDuration,
            (value) => value.toMap(),
          ),
      'validUntilTime': validUntilTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      validUntilDuration: pulumi.decodeObjectInput(
        map['validUntilDuration'],
        DurationResponse.fromMap,
      ),
      validUntilTime: pulumi.decodeInput(
        map['validUntilTime'],
        pulumi.decodeString,
      ),
    );
  }
}
