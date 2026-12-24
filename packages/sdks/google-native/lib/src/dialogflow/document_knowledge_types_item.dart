import 'package:pulumi/pulumi.dart' as pulumi;

enum DocumentKnowledgeTypesItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  knowledgeTypeUnspecified("KNOWLEDGE_TYPE_UNSPECIFIED"),
  faq("FAQ"),
  extractiveQa("EXTRACTIVE_QA"),
  articleSuggestion("ARTICLE_SUGGESTION"),
  agentFacingSmartReply("AGENT_FACING_SMART_REPLY");

  static DocumentKnowledgeTypesItem fromValue(String value) => switch (value) {
    "KNOWLEDGE_TYPE_UNSPECIFIED" => .knowledgeTypeUnspecified,
    "FAQ" => .faq,
    "EXTRACTIVE_QA" => .extractiveQa,
    "ARTICLE_SUGGESTION" => .articleSuggestion,
    "AGENT_FACING_SMART_REPLY" => .agentFacingSmartReply,
    _ => throw ArgumentError(
      'Unknown DocumentKnowledgeTypesItem value: $value',
    ),
  };
}
