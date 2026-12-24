// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPartCodeExecutionResult({
  /// The identifier of the ExecutableCode part this result is for.
  final pulumi.Input<String?>? id,

  /// Outcome of the code execution. Possible values: ["OUTCOME_UNSPECIFIED", "OUTCOME_OK", "OUTCOME_FAILED", "OUTCOME_DEADLINE_EXCEEDED"]
  required final pulumi.Input<String> outcome,

  /// Contains stdout when code execution is successful, stderr or other description otherwise.
  final pulumi.Input<String?>? output,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'outcome': outcome, 'output': ?output};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      outcome: pulumi.decodeInput(map['outcome'], pulumi.decodeString),
      output: pulumi.decodeOptionalInput(map['output'], pulumi.decodeString),
    );
  }
}
