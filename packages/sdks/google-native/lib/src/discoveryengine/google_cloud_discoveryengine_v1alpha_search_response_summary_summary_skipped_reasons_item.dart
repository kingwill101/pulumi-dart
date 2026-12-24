import 'package:pulumi/pulumi.dart' as pulumi;

enum GoogleCloudDiscoveryengineV1alphaSearchResponseSummarySummarySkippedReasonsItem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  summarySkippedReasonUnspecified("SUMMARY_SKIPPED_REASON_UNSPECIFIED"),
  adversarialQueryIgnored("ADVERSARIAL_QUERY_IGNORED"),
  nonSummarySeekingQueryIgnored("NON_SUMMARY_SEEKING_QUERY_IGNORED"),
  outOfDomainQueryIgnored("OUT_OF_DOMAIN_QUERY_IGNORED"),
  potentialPolicyViolation("POTENTIAL_POLICY_VIOLATION"),
  llmAddonNotEnabled("LLM_ADDON_NOT_ENABLED");

  static GoogleCloudDiscoveryengineV1alphaSearchResponseSummarySummarySkippedReasonsItem
  fromValue(String value) => switch (value) {
    "SUMMARY_SKIPPED_REASON_UNSPECIFIED" => .summarySkippedReasonUnspecified,
    "ADVERSARIAL_QUERY_IGNORED" => .adversarialQueryIgnored,
    "NON_SUMMARY_SEEKING_QUERY_IGNORED" => .nonSummarySeekingQueryIgnored,
    "OUT_OF_DOMAIN_QUERY_IGNORED" => .outOfDomainQueryIgnored,
    "POTENTIAL_POLICY_VIOLATION" => .potentialPolicyViolation,
    "LLM_ADDON_NOT_ENABLED" => .llmAddonNotEnabled,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDiscoveryengineV1alphaSearchResponseSummarySummarySkippedReasonsItem value: $value',
    ),
  };
}
