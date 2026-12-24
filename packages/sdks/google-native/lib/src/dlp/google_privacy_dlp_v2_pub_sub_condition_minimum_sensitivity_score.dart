import 'package:pulumi/pulumi.dart' as pulumi;

/// The minimum sensitivity level that triggers the condition.
enum GooglePrivacyDlpV2PubSubConditionMinimumSensitivityScore(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  profileScoreBucketUnspecified("PROFILE_SCORE_BUCKET_UNSPECIFIED"),
  high("HIGH"),
  mediumOrHigh("MEDIUM_OR_HIGH");

  static GooglePrivacyDlpV2PubSubConditionMinimumSensitivityScore fromValue(
    String value,
  ) => switch (value) {
    "PROFILE_SCORE_BUCKET_UNSPECIFIED" => .profileScoreBucketUnspecified,
    "HIGH" => .high,
    "MEDIUM_OR_HIGH" => .mediumOrHigh,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2PubSubConditionMinimumSensitivityScore value: $value',
    ),
  };
}
