// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentFlowDefinitionNodeConfigurationKnowledgeBaseGuardrailConfiguration({
  /// Unique identifier of the guardrail.
  required final pulumi.Input<String> guardrailIdentifier,

  /// Version of the guardrail.
  required final pulumi.Input<String> guardrailVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'guardrailIdentifier': guardrailIdentifier,
      'guardrailVersion': guardrailVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      guardrailIdentifier: pulumi.decodeInput(
        map['guardrailIdentifier'],
        pulumi.decodeString,
      ),
      guardrailVersion: pulumi.decodeInput(
        map['guardrailVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
