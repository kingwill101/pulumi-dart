// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'expression_warning_patch.dart';

/// TypeChecking contains results of type checking the expressions in the ValidatingAdmissionPolicy
class const TypeCheckingPatch({
  /// expressionWarnings contains the type checking warnings for each expression.
  final pulumi.Input<List<ExpressionWarningPatch>?>? expressionWarnings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressionWarnings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressionWarningPatch>,
            List<Map<String, dynamic>>
          >(
            expressionWarnings,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressionWarningPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressionWarnings: pulumi.decodeOptionalInput(
        map['expressionWarnings'],
        (value) =>
            pulumi.decodeObjectList(value, ExpressionWarningPatch.fromMap),
      ),
    );
  }
}
