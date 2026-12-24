// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolWidgetToolTextResponseConfig({
  /// Optional. The static text response to return when type is STATIC.
  final pulumi.Input<String?>? staticText,

  /// Optional. Instruction for the LLM on how to generate the text response. Used as
  /// the description for the text response parameter if type is LLM_GENERATED.
  final pulumi.Input<String?>? textResponseInstruction,

  /// Optional. The strategy for providing the text response.
  /// Possible values:
  /// TYPE_UNSPECIFIED
  /// NONE
  /// LLM_GENERATED
  /// STATIC
  /// Possible values are: `TYPE_UNSPECIFIED`, `NONE`, `LLM_GENERATED`, `STATIC`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'staticText': ?staticText,
      'textResponseInstruction': ?textResponseInstruction,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      staticText: pulumi.decodeOptionalInput(
        map['staticText'],
        pulumi.decodeString,
      ),
      textResponseInstruction: pulumi.decodeOptionalInput(
        map['textResponseInstruction'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
