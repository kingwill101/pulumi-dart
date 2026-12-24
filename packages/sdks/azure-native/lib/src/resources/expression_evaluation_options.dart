// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether template expressions are evaluated within the scope of the parent template or nested template.
class const ExpressionEvaluationOptions({
  /// The scope to be used for evaluation of parameters, variables and functions in a nested template.
  final pulumi.Input<dynamic>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scope': ?scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scope: pulumi.decodeOptionalInput(map['scope'], (value) => value),
    );
  }
}
