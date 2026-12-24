// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Nested representation of a complex expression.
class const ExpressionV2Response({
  /// List of nested expressions.
  final pulumi.Input<List<ExpressionV2Response>?>? operands,

  /// Expression operator value Type: list of strings.
  final pulumi.Input<List<String>?>? operators,

  /// Type of expressions supported by the system. Type: string.
  final pulumi.Input<String?>? type,

  /// Value for Constant/Field Type: object.
  final pulumi.Input<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operands':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressionV2Response>,
            List<Map<String, dynamic>>
          >(
            operands,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressionV2Response,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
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
        (value) => pulumi.decodeObjectList(value, ExpressionV2Response.fromMap),
      ),
      operators: pulumi.decodeOptionalInput(
        map['operators'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
    );
  }
}
