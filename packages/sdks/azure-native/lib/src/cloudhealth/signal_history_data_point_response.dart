// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A data point in the signal time series
class const SignalHistoryDataPointResponse({
  /// Additional context as provided by the submitter
  final pulumi.Input<String?>? additionalContext,

  /// Health state at this point in time
  required final pulumi.Input<String> healthState,

  /// Timestamp of the data point
  required final pulumi.Input<String> occurredAt,

  /// Signal value at this point in time
  final pulumi.Input<double?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalContext': ?additionalContext,
      'healthState': healthState,
      'occurredAt': occurredAt,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalContext: pulumi.decodeOptionalInput(
        map['additionalContext'],
        pulumi.decodeString,
      ),
      healthState: pulumi.decodeInput(map['healthState'], pulumi.decodeString),
      occurredAt: pulumi.decodeInput(map['occurredAt'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeNumber),
    );
  }
}
