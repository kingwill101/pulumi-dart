// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Position contains source position information about the stack trace element such as line number, column number and length of the code block in bytes.
class const PositionResponseWorkflowexecutionsV1beta({
  /// The source code column position (of the line) the current instruction was generated from.
  required final pulumi.Input<String> column,

  /// The number of bytes of source code making up this stack trace element.
  required final pulumi.Input<String> length,

  /// The source code line number the current instruction was generated from.
  required final pulumi.Input<String> line,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'column': column, 'length': length, 'line': line};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      column: pulumi.decodeInput(map['column'], pulumi.decodeString),
      length: pulumi.decodeInput(map['length'], pulumi.decodeString),
      line: pulumi.decodeInput(map['line'], pulumi.decodeString),
    );
  }
}
