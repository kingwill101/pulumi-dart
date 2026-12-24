// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a filtering condition.
class const ConditionSliResponse({
  /// Dimension name used in filtering.
  final pulumi.Input<String?>? dimensionName,

  /// Operator used in the filtering condition.
  required final pulumi.Input<String> operator,

  /// Defines the sampling type.
  final pulumi.Input<String?>? samplingType,

  /// Scalar function applied for filtering.
  final pulumi.Input<String?>? scalarFunction,

  /// Value used in filtering. For most operators (eq, ne, lt, lte, gt, gte, startswith, notstartswith, contains, notcontains) this is a single value (for example "GetContosoUsers"). For the `in` and `notin` operators, multiple values must be joined by the delimiter `^^` (for example "east^^west^^north").
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensionName': ?dimensionName,
      'operator': operator,
      'samplingType': ?samplingType,
      'scalarFunction': ?scalarFunction,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensionName: pulumi.decodeOptionalInput(
        map['dimensionName'],
        pulumi.decodeString,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      samplingType: pulumi.decodeOptionalInput(
        map['samplingType'],
        pulumi.decodeString,
      ),
      scalarFunction: pulumi.decodeOptionalInput(
        map['scalarFunction'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
