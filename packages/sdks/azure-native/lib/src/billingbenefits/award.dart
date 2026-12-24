// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'commitment.dart';

/// Award details for milestone completion
class const Award({
  /// Credit amount to be awarded
  final pulumi.Input<Commitment?>? credit,

  /// Duration for which the benefit is active. Will be in format P{int}M or P{int}Y. Any values representing up to 12 years are valid. Upper limit examples: P144M, P12Y.
  final pulumi.Input<String?>? duration,

  /// End date when the credit expires
  final pulumi.Input<String?>? endAt,

  /// Start date when the credit becomes effective
  final pulumi.Input<String?>? startAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credit':
          ?pulumi.Input.mapOptionalInputValue<Commitment, Map<String, dynamic>>(
            credit,
            (value) => value.toMap(),
          ),
      'duration': ?duration,
      'endAt': ?endAt,
      'startAt': ?startAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credit: pulumi.decodeOptionalObjectInput(
        map['credit'],
        Commitment.fromMap,
      ),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      endAt: pulumi.decodeOptionalInput(map['endAt'], pulumi.decodeString),
      startAt: pulumi.decodeOptionalInput(map['startAt'], pulumi.decodeString),
    );
  }
}
