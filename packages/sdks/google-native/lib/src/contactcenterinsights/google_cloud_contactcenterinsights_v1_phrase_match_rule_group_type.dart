import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of this phrase match rule group.
enum GoogleCloudContactcenterinsightsV1PhraseMatchRuleGroupType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  phraseMatchRuleGroupTypeUnspecified(
    "PHRASE_MATCH_RULE_GROUP_TYPE_UNSPECIFIED",
  ),
  allOf("ALL_OF"),
  anyOf("ANY_OF");

  static GoogleCloudContactcenterinsightsV1PhraseMatchRuleGroupType fromValue(
    String value,
  ) => switch (value) {
    "PHRASE_MATCH_RULE_GROUP_TYPE_UNSPECIFIED" =>
      .phraseMatchRuleGroupTypeUnspecified,
    "ALL_OF" => .allOf,
    "ANY_OF" => .anyOf,
    _ => throw ArgumentError(
      'Unknown GoogleCloudContactcenterinsightsV1PhraseMatchRuleGroupType value: $value',
    ),
  };
}
