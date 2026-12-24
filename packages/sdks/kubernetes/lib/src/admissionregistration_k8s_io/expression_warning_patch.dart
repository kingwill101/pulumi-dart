// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ExpressionWarning is a warning information that targets a specific expression.
class const ExpressionWarningPatch({
  /// fieldRef is the path to the field that refers to the expression. For example, the reference to the expression of the first item of validations is "spec.validations[0].expression"
  final pulumi.Input<String?>? fieldRef,

  /// warning contains the content of type checking information in a human-readable form. Each line of the warning contains the type that the expression is checked against, followed by the type check error from the compiler.
  final pulumi.Input<String?>? warning,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fieldRef': ?fieldRef, 'warning': ?warning};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldRef: pulumi.decodeOptionalInput(
        map['fieldRef'],
        pulumi.decodeString,
      ),
      warning: pulumi.decodeOptionalInput(map['warning'], pulumi.decodeString),
    );
  }
}
