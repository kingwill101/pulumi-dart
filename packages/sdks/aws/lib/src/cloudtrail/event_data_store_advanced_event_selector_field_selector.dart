// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventDataStoreAdvancedEventSelectorFieldSelector({
  /// A list of values that includes events that match the last few characters of the event record field specified as the value of `field`.
  final pulumi.Input<List<String>?>? endsWiths,

  /// A list of values that includes events that match the exact value of the event record field specified as the value of `field`. This is the only valid operator that you can use with the `readOnly`, `eventCategory`, and `resources.type` fields.
  final pulumi.Input<List<String>?>? equals,

  /// Specifies a field in an event record on which to filter events to be logged. You can specify only the following values: `readOnly`, `eventSource`, `eventName`, `eventCategory`, `resources.type`, `resources.ARN`.
  final pulumi.Input<String?>? field,

  /// A list of values that excludes events that match the last few characters of the event record field specified as the value of `field`.
  final pulumi.Input<List<String>?>? notEndsWiths,

  /// A list of values that excludes events that match the exact value of the event record field specified as the value of `field`.
  final pulumi.Input<List<String>?>? notEquals,

  /// A list of values that excludes events that match the first few characters of the event record field specified as the value of `field`.
  final pulumi.Input<List<String>?>? notStartsWiths,

  /// A list of values that includes events that match the first few characters of the event record field specified as the value of `field`.
  final pulumi.Input<List<String>?>? startsWiths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endsWiths': ?endsWiths,
      'equals': ?equals,
      'field': ?field,
      'notEndsWiths': ?notEndsWiths,
      'notEquals': ?notEquals,
      'notStartsWiths': ?notStartsWiths,
      'startsWiths': ?startsWiths,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endsWiths: pulumi.decodeOptionalInput(
        map['endsWiths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      equals: pulumi.decodeOptionalInput(
        map['equals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
      notEndsWiths: pulumi.decodeOptionalInput(
        map['notEndsWiths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notEquals: pulumi.decodeOptionalInput(
        map['notEquals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notStartsWiths: pulumi.decodeOptionalInput(
        map['notStartsWiths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      startsWiths: pulumi.decodeOptionalInput(
        map['startsWiths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
