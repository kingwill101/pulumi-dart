// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreMemoryStrategyConfigurationExtraction({
  /// Additional text to append to the model prompt for extraction processing.
  required final pulumi.Input<String> appendToPrompt,

  /// ID of the foundation model to use for extraction processing.
  required final pulumi.Input<String> modelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appendToPrompt': appendToPrompt,
      'modelId': modelId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appendToPrompt: pulumi.decodeInput(
        map['appendToPrompt'],
        pulumi.decodeString,
      ),
      modelId: pulumi.decodeInput(map['modelId'], pulumi.decodeString),
    );
  }
}
