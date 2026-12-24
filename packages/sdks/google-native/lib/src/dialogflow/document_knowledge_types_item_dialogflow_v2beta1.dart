import 'package:pulumi/pulumi.dart' as pulumi;

enum DocumentKnowledgeTypesItemDialogflowV2beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  knowledgeTypeUnspecified("KNOWLEDGE_TYPE_UNSPECIFIED"),
  faq("FAQ"),
  extractiveQa("EXTRACTIVE_QA"),
  articleSuggestion("ARTICLE_SUGGESTION"),
  agentFacingSmartReply("AGENT_FACING_SMART_REPLY"),
  smartReply("SMART_REPLY");

  static DocumentKnowledgeTypesItemDialogflowV2beta1 fromValue(String value) =>
      switch (value) {
        "KNOWLEDGE_TYPE_UNSPECIFIED" => .knowledgeTypeUnspecified,
        "FAQ" => .faq,
        "EXTRACTIVE_QA" => .extractiveQa,
        "ARTICLE_SUGGESTION" => .articleSuggestion,
        "AGENT_FACING_SMART_REPLY" => .agentFacingSmartReply,
        "SMART_REPLY" => .smartReply,
        _ => throw ArgumentError(
          'Unknown DocumentKnowledgeTypesItemDialogflowV2beta1 value: $value',
        ),
      };
}
