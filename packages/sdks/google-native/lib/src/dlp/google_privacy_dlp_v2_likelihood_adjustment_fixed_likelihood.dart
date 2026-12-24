import 'package:pulumi/pulumi.dart' as pulumi;

/// Set the likelihood of a finding to a fixed value.
enum GooglePrivacyDlpV2LikelihoodAdjustmentFixedLikelihood(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  likelihoodUnspecified("LIKELIHOOD_UNSPECIFIED"),
  veryUnlikely("VERY_UNLIKELY"),
  unlikely("UNLIKELY"),
  possible("POSSIBLE"),
  likely("LIKELY"),
  veryLikely("VERY_LIKELY");

  static GooglePrivacyDlpV2LikelihoodAdjustmentFixedLikelihood fromValue(
    String value,
  ) => switch (value) {
    "LIKELIHOOD_UNSPECIFIED" => .likelihoodUnspecified,
    "VERY_UNLIKELY" => .veryUnlikely,
    "UNLIKELY" => .unlikely,
    "POSSIBLE" => .possible,
    "LIKELY" => .likely,
    "VERY_LIKELY" => .veryLikely,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2LikelihoodAdjustmentFixedLikelihood value: $value',
    ),
  };
}
