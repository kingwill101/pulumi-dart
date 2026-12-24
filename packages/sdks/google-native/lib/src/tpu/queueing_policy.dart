// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interval.dart';

/// Defines the policy of the QueuedRequest.
class const QueueingPolicy({
  /// A relative time after which resources may be created.
  final pulumi.Input<String?>? validAfterDuration,

  /// An absolute time at which resources may be created.
  final pulumi.Input<String?>? validAfterTime,

  /// An absolute time interval within which resources may be created.
  final pulumi.Input<Interval?>? validInterval,

  /// A relative time after which resources should not be created. If the request cannot be fulfilled by this time the request will be failed.
  final pulumi.Input<String?>? validUntilDuration,

  /// An absolute time after which resources should not be created. If the request cannot be fulfilled by this time the request will be failed.
  final pulumi.Input<String?>? validUntilTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'validAfterDuration': ?validAfterDuration,
      'validAfterTime': ?validAfterTime,
      'validInterval':
          ?pulumi.Input.mapOptionalInputValue<Interval, Map<String, dynamic>>(
            validInterval,
            (value) => value.toMap(),
          ),
      'validUntilDuration': ?validUntilDuration,
      'validUntilTime': ?validUntilTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      validAfterDuration: pulumi.decodeOptionalInput(
        map['validAfterDuration'],
        pulumi.decodeString,
      ),
      validAfterTime: pulumi.decodeOptionalInput(
        map['validAfterTime'],
        pulumi.decodeString,
      ),
      validInterval: pulumi.decodeOptionalObjectInput(
        map['validInterval'],
        Interval.fromMap,
      ),
      validUntilDuration: pulumi.decodeOptionalInput(
        map['validUntilDuration'],
        pulumi.decodeString,
      ),
      validUntilTime: pulumi.decodeOptionalInput(
        map['validUntilTime'],
        pulumi.decodeString,
      ),
    );
  }
}
