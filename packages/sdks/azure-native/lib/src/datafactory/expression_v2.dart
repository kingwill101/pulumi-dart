// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Nested representation of a complex expression.
class const ExpressionV2({
  /// List of nested expressions.
  final pulumi.Input<List<ExpressionV2>?>? operands,

  /// Expression operator value Type: list of strings.
  final pulumi.Input<List<String>?>? operators,

  /// Type of expressions supported by the system. Type: string.
  final pulumi.Input<dynamic>? type,

  /// Value for Constant/Field Type: object.
  final pulumi.Input<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operands':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressionV2>,
            List<Map<String, dynamic>>
          >(
            operands,
            (value) =>
                pulumi.Input.encodeList<ExpressionV2, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'operators': ?operators,
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operands: pulumi.decodeOptionalInput(
        map['operands'],
        (value) => pulumi.decodeObjectList(value, ExpressionV2.fromMap),
      ),
      operators: pulumi.decodeOptionalInput(
        map['operators'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
    );
  }
}
