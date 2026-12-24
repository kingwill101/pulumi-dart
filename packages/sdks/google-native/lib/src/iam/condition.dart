// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An IAM Condition for a given binding. See https://cloud.google.com/iam/docs/conditions-overview for additional details.
class const Condition({
  /// An optional description of the expression. This is a longer text which describes the expression, e.g., when hovering over it in a UI.
  final pulumi.Input<String?>? description,

  /// Textual representation of an expression in Common Expression Language syntax.
  required final pulumi.Input<String> expression,

  /// A title for the expression, i.e. a short string describing its purpose.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'expression': expression,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
