// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'money.dart';

/// Compensation range.
class const CompensationRange({
  /// Optional. The maximum amount of compensation. If left empty, the value is set to a maximal compensation value and the currency code is set to match the currency code of min_compensation.
  final pulumi.Input<Money?>? maxCompensation,

  /// Optional. The minimum amount of compensation. If left empty, the value is set to zero and the currency code is set to match the currency code of max_compensation.
  final pulumi.Input<Money?>? minCompensation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxCompensation':
          ?pulumi.Input.mapOptionalInputValue<Money, Map<String, dynamic>>(
            maxCompensation,
            (value) => value.toMap(),
          ),
      'minCompensation':
          ?pulumi.Input.mapOptionalInputValue<Money, Map<String, dynamic>>(
            minCompensation,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxCompensation: pulumi.decodeOptionalObjectInput(
        map['maxCompensation'],
        Money.fromMap,
      ),
      minCompensation: pulumi.decodeOptionalObjectInput(
        map['minCompensation'],
        Money.fromMap,
      ),
    );
  }
}
