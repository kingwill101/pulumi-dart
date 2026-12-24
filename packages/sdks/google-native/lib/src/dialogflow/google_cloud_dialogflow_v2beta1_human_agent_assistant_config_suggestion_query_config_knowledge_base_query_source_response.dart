// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Knowledge base source settings. Supported features: ARTICLE_SUGGESTION, FAQ.
class const GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionQueryConfigKnowledgeBaseQuerySourceResponse({
  /// Knowledge bases to query. Format: `projects//locations//knowledgeBases/`. Currently, only one knowledge base is supported.
  required final pulumi.Input<List<String>> knowledgeBases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'knowledgeBases': knowledgeBases};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      knowledgeBases: pulumi.decodeInput(
        map['knowledgeBases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
