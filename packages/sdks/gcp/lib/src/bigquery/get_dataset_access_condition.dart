// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatasetAccessCondition({
  /// Description of the expression. This is a longer text which describes the expression,
  /// e.g. when hovered over it in a UI.
  required final pulumi.Input<String> description,

  /// Textual representation of an expression in Common Expression Language syntax.
  required final pulumi.Input<String> expression,

  /// String indicating the location of the expression for error reporting, e.g. a file
  /// name and a position in the file.
  required final pulumi.Input<String> location,

  /// Title for the expression, i.e. a short string describing its purpose.
  /// This can be used e.g. in UIs which allow to enter the expression.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'expression': expression,
      'location': location,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
