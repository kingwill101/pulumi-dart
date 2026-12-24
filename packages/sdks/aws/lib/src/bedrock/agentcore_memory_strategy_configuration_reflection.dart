// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreMemoryStrategyConfigurationReflection({
  /// Additional text to append to the model prompt for reflection processing.
  required final pulumi.Input<String> appendToPrompt,

  /// ID of the foundation model to use for reflection processing.
  required final pulumi.Input<String> modelId,

  /// Namespace templates for episodic reflection. Can be less nested than the episodic namespaces.
  required final pulumi.Input<List<String>> namespaceTemplates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appendToPrompt': appendToPrompt,
      'modelId': modelId,
      'namespaceTemplates': namespaceTemplates,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appendToPrompt: pulumi.decodeInput(
        map['appendToPrompt'],
        pulumi.decodeString,
      ),
      modelId: pulumi.decodeInput(map['modelId'], pulumi.decodeString),
      namespaceTemplates: pulumi.decodeInput(
        map['namespaceTemplates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
