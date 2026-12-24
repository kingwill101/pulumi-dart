// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleCompilationDiagnosticPosition({
  /// (Output)
  /// Output only. End column number, beginning at 1.
  final pulumi.Input<int?>? endColumn,

  /// (Output)
  /// Output only. End line number, beginning at 1.
  final pulumi.Input<int?>? endLine,

  /// (Output)
  /// Output only. Start column number, beginning at 1.
  final pulumi.Input<int?>? startColumn,

  /// (Output)
  /// Output only. Start line number, beginning at 1.
  final pulumi.Input<int?>? startLine,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endColumn': ?endColumn,
      'endLine': ?endLine,
      'startColumn': ?startColumn,
      'startLine': ?startLine,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endColumn: pulumi.decodeOptionalInput(map['endColumn'], pulumi.decodeInt),
      endLine: pulumi.decodeOptionalInput(map['endLine'], pulumi.decodeInt),
      startColumn: pulumi.decodeOptionalInput(
        map['startColumn'],
        pulumi.decodeInt,
      ),
      startLine: pulumi.decodeOptionalInput(map['startLine'], pulumi.decodeInt),
    );
  }
}
