// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'int_comparison_filter_value_comparison.dart';

/// Filter based on relation between source value and compare value of type integer in ConditionalColumnSetValue
class const IntComparisonFilter({
  /// Integer compare value to be used
  required final pulumi.Input<String> value,

  /// Relation between source value and compare value
  required final pulumi.Input<IntComparisonFilterValueComparison>
  valueComparison,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': value,
      'valueComparison':
          pulumi.Input.mapInputValue<
            IntComparisonFilterValueComparison,
            String
          >(valueComparison, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
      valueComparison: pulumi.decodeEnumInput(
        map['valueComparison'],
        IntComparisonFilterValueComparison.fromValue,
      ),
    );
  }
}
