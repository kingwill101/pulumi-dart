// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationEmbeddingModelConfigurationBedrockEmbeddingModelConfigurationAudioSegmentationConfiguration({
  /// Duration in seconds for each audio or video segment.
  required final pulumi.Input<int> fixedLengthDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fixedLengthDuration': fixedLengthDuration};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixedLengthDuration: pulumi.decodeInput(
        map['fixedLengthDuration'],
        pulumi.decodeInt,
      ),
    );
  }
}
