import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of Human Agent Assistant API feature to request.
enum GoogleCloudDialogflowV2SuggestionFeatureType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  articleSuggestion("ARTICLE_SUGGESTION"),
  faq("FAQ"),
  smartReply("SMART_REPLY"),
  knowledgeSearch("KNOWLEDGE_SEARCH");

  static GoogleCloudDialogflowV2SuggestionFeatureType fromValue(String value) =>
      switch (value) {
        "TYPE_UNSPECIFIED" => .typeUnspecified,
        "ARTICLE_SUGGESTION" => .articleSuggestion,
        "FAQ" => .faq,
        "SMART_REPLY" => .smartReply,
        "KNOWLEDGE_SEARCH" => .knowledgeSearch,
        _ => throw ArgumentError(
          'Unknown GoogleCloudDialogflowV2SuggestionFeatureType value: $value',
        ),
      };
}
