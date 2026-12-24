import 'package:pulumi/pulumi.dart' as pulumi;

/// The minimum data risk score that triggers the condition.
enum GooglePrivacyDlpV2PubSubConditionMinimumRiskScore(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  profileScoreBucketUnspecified("PROFILE_SCORE_BUCKET_UNSPECIFIED"),
  high("HIGH"),
  mediumOrHigh("MEDIUM_OR_HIGH");

  static GooglePrivacyDlpV2PubSubConditionMinimumRiskScore fromValue(
    String value,
  ) => switch (value) {
    "PROFILE_SCORE_BUCKET_UNSPECIFIED" => .profileScoreBucketUnspecified,
    "HIGH" => .high,
    "MEDIUM_OR_HIGH" => .mediumOrHigh,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2PubSubConditionMinimumRiskScore value: $value',
    ),
  };
}
