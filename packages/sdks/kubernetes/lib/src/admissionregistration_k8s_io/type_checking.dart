// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'expression_warning.dart';

/// TypeChecking contains results of type checking the expressions in the ValidatingAdmissionPolicy
class const TypeChecking({
  /// expressionWarnings contains the type checking warnings for each expression.
  final pulumi.Input<List<ExpressionWarning>?>? expressionWarnings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressionWarnings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressionWarning>,
            List<Map<String, dynamic>>
          >(
            expressionWarnings,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressionWarning,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressionWarnings: pulumi.decodeOptionalInput(
        map['expressionWarnings'],
        (value) => pulumi.decodeObjectList(value, ExpressionWarning.fromMap),
      ),
    );
  }
}
