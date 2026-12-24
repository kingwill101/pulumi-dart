import 'package:pulumi/pulumi.dart' as pulumi;

/// Only returns findings equal to or above this threshold. This field is required or else the configuration fails.
enum GooglePrivacyDlpV2InfoTypeLikelihoodMinLikelihood(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  likelihoodUnspecified("LIKELIHOOD_UNSPECIFIED"),
  veryUnlikely("VERY_UNLIKELY"),
  unlikely("UNLIKELY"),
  possible("POSSIBLE"),
  likely("LIKELY"),
  veryLikely("VERY_LIKELY");

  static GooglePrivacyDlpV2InfoTypeLikelihoodMinLikelihood fromValue(
    String value,
  ) => switch (value) {
    "LIKELIHOOD_UNSPECIFIED" => .likelihoodUnspecified,
    "VERY_UNLIKELY" => .veryUnlikely,
    "UNLIKELY" => .unlikely,
    "POSSIBLE" => .possible,
    "LIKELY" => .likely,
    "VERY_LIKELY" => .veryLikely,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2InfoTypeLikelihoodMinLikelihood value: $value',
    ),
  };
}
