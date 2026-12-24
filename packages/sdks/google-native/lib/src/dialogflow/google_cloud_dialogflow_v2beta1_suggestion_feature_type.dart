import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of Human Agent Assistant API feature to request.
enum GoogleCloudDialogflowV2beta1SuggestionFeatureType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  articleSuggestion("ARTICLE_SUGGESTION"),
  faq("FAQ"),
  smartReply("SMART_REPLY"),
  dialogflowAssist("DIALOGFLOW_ASSIST"),
  conversationSummarization("CONVERSATION_SUMMARIZATION"),
  knowledgeSearch("KNOWLEDGE_SEARCH");

  static GoogleCloudDialogflowV2beta1SuggestionFeatureType fromValue(
    String value,
  ) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "ARTICLE_SUGGESTION" => .articleSuggestion,
    "FAQ" => .faq,
    "SMART_REPLY" => .smartReply,
    "DIALOGFLOW_ASSIST" => .dialogflowAssist,
    "CONVERSATION_SUMMARIZATION" => .conversationSummarization,
    "KNOWLEDGE_SEARCH" => .knowledgeSearch,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowV2beta1SuggestionFeatureType value: $value',
    ),
  };
}
