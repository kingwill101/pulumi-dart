// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interval_response.dart';

/// Defines the policy of the QueuedRequest.
class const QueueingPolicyResponse({
  /// A relative time after which resources may be created.
  required final pulumi.Input<String> validAfterDuration,

  /// An absolute time at which resources may be created.
  required final pulumi.Input<String> validAfterTime,

  /// An absolute time interval within which resources may be created.
  required final pulumi.Input<IntervalResponse> validInterval,

  /// A relative time after which resources should not be created. If the request cannot be fulfilled by this time the request will be failed.
  required final pulumi.Input<String> validUntilDuration,

  /// An absolute time after which resources should not be created. If the request cannot be fulfilled by this time the request will be failed.
  required final pulumi.Input<String> validUntilTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'validAfterDuration': validAfterDuration,
      'validAfterTime': validAfterTime,
      'validInterval':
          pulumi.Input.mapInputValue<IntervalResponse, Map<String, dynamic>>(
            validInterval,
            (value) => value.toMap(),
          ),
      'validUntilDuration': validUntilDuration,
      'validUntilTime': validUntilTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      validAfterDuration: pulumi.decodeInput(
        map['validAfterDuration'],
        pulumi.decodeString,
      ),
      validAfterTime: pulumi.decodeInput(
        map['validAfterTime'],
        pulumi.decodeString,
      ),
      validInterval: pulumi.decodeObjectInput(
        map['validInterval'],
        IntervalResponse.fromMap,
      ),
      validUntilDuration: pulumi.decodeInput(
        map['validUntilDuration'],
        pulumi.decodeString,
      ),
      validUntilTime: pulumi.decodeInput(
        map['validUntilTime'],
        pulumi.decodeString,
      ),
    );
  }
}
