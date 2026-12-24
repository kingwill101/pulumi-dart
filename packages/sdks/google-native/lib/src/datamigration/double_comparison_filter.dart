// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'double_comparison_filter_value_comparison.dart';

/// Filter based on relation between source value and compare value of type double in ConditionalColumnSetValue
class const DoubleComparisonFilter({
  /// Double compare value to be used
  required final pulumi.Input<double> value,

  /// Relation between source value and compare value
  required final pulumi.Input<DoubleComparisonFilterValueComparison>
  valueComparison,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': value,
      'valueComparison':
          pulumi.Input.mapInputValue<
            DoubleComparisonFilterValueComparison,
            String
          >(valueComparison, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
      valueComparison: pulumi.decodeEnumInput(
        map['valueComparison'],
        DoubleComparisonFilterValueComparison.fromValue,
      ),
    );
  }
}
