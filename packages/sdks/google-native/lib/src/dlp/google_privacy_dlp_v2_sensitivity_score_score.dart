import 'package:pulumi/pulumi.dart' as pulumi;

/// The sensitivity score applied to the resource.
enum GooglePrivacyDlpV2SensitivityScoreScore(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sensitivityScoreUnspecified("SENSITIVITY_SCORE_UNSPECIFIED"),
  sensitivityLow("SENSITIVITY_LOW"),
  sensitivityModerate("SENSITIVITY_MODERATE"),
  sensitivityHigh("SENSITIVITY_HIGH");

  static GooglePrivacyDlpV2SensitivityScoreScore fromValue(String value) =>
      switch (value) {
        "SENSITIVITY_SCORE_UNSPECIFIED" => .sensitivityScoreUnspecified,
        "SENSITIVITY_LOW" => .sensitivityLow,
        "SENSITIVITY_MODERATE" => .sensitivityModerate,
        "SENSITIVITY_HIGH" => .sensitivityHigh,
        _ => throw ArgumentError(
          'Unknown GooglePrivacyDlpV2SensitivityScoreScore value: $value',
        ),
      };
}
