// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Filter based on relation between source value and compare value of type double in ConditionalColumnSetValue
class const DoubleComparisonFilterResponse({
  /// Double compare value to be used
  required final pulumi.Input<double> value,

  /// Relation between source value and compare value
  required final pulumi.Input<String> valueComparison,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': value,
      'valueComparison': valueComparison,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
      valueComparison: pulumi.decodeInput(
        map['valueComparison'],
        pulumi.decodeString,
      ),
    );
  }
}
