// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScriptStackFrameResponse({
  /// One-based end column.
  required final pulumi.Input<int> endColumn,

  /// One-based end line.
  required final pulumi.Input<int> endLine,

  /// Name of the active procedure, empty if in a top-level script.
  required final pulumi.Input<String> procedureId,

  /// One-based start column.
  required final pulumi.Input<int> startColumn,

  /// One-based start line.
  required final pulumi.Input<int> startLine,

  /// Text of the current statement/expression.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endColumn': endColumn,
      'endLine': endLine,
      'procedureId': procedureId,
      'startColumn': startColumn,
      'startLine': startLine,
      'text': text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endColumn: pulumi.decodeInput(map['endColumn'], pulumi.decodeInt),
      endLine: pulumi.decodeInput(map['endLine'], pulumi.decodeInt),
      procedureId: pulumi.decodeInput(map['procedureId'], pulumi.decodeString),
      startColumn: pulumi.decodeInput(map['startColumn'], pulumi.decodeInt),
      startLine: pulumi.decodeInput(map['startLine'], pulumi.decodeInt),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
