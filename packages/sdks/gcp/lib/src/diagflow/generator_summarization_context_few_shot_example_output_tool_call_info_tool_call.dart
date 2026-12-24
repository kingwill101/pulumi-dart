// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GeneratorSummarizationContextFewShotExampleOutputToolCallInfoToolCall({
  /// The name of the tool's action associated with this call.
  final pulumi.Input<String?>? action,

  /// The tool associated with this call.
  final pulumi.Input<String?>? tool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': ?action, 'tool': ?tool};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      tool: pulumi.decodeOptionalInput(map['tool'], pulumi.decodeString),
    );
  }
}
