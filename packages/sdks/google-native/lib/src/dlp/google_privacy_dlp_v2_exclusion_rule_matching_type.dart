import 'package:pulumi/pulumi.dart' as pulumi;

/// How the rule is applied, see MatchingType documentation for details.
enum GooglePrivacyDlpV2ExclusionRuleMatchingType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  matchingTypeUnspecified("MATCHING_TYPE_UNSPECIFIED"),
  matchingTypeFullMatch("MATCHING_TYPE_FULL_MATCH"),
  matchingTypePartialMatch("MATCHING_TYPE_PARTIAL_MATCH"),
  matchingTypeInverseMatch("MATCHING_TYPE_INVERSE_MATCH");

  static GooglePrivacyDlpV2ExclusionRuleMatchingType fromValue(String value) =>
      switch (value) {
        "MATCHING_TYPE_UNSPECIFIED" => .matchingTypeUnspecified,
        "MATCHING_TYPE_FULL_MATCH" => .matchingTypeFullMatch,
        "MATCHING_TYPE_PARTIAL_MATCH" => .matchingTypePartialMatch,
        "MATCHING_TYPE_INVERSE_MATCH" => .matchingTypeInverseMatch,
        _ => throw ArgumentError(
          'Unknown GooglePrivacyDlpV2ExclusionRuleMatchingType value: $value',
        ),
      };
}
