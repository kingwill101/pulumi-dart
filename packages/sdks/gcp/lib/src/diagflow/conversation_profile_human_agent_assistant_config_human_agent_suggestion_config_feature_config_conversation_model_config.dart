// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfigConversationModelConfig({
  /// Version of current baseline model. It will be ignored if model is set. Valid versions are: Article Suggestion baseline model: - 0.9 - 1.0 (default) Summarization baseline model: - 1.0
  final pulumi.Input<String?>? baselineModelVersion,

  /// Conversation model resource name. Format: projects/&lt;Project ID&gt;/conversationModels/&lt;Model ID&gt;.
  final pulumi.Input<String?>? model,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baselineModelVersion': ?baselineModelVersion,
      'model': ?model,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baselineModelVersion: pulumi.decodeOptionalInput(
        map['baselineModelVersion'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
    );
  }
}
