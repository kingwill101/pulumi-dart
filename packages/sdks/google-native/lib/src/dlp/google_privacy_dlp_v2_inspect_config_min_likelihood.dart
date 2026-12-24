import 'package:pulumi/pulumi.dart' as pulumi;

/// Only returns findings equal to or above this threshold. The default is POSSIBLE. In general, the highest likelihood setting yields the fewest findings in results and the lowest chance of a false positive. For more information, see [Match likelihood](https://cloud.google.com/dlp/docs/likelihood).
enum GooglePrivacyDlpV2InspectConfigMinLikelihood(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  likelihoodUnspecified("LIKELIHOOD_UNSPECIFIED"),
  veryUnlikely("VERY_UNLIKELY"),
  unlikely("UNLIKELY"),
  possible("POSSIBLE"),
  likely("LIKELY"),
  veryLikely("VERY_LIKELY");

  static GooglePrivacyDlpV2InspectConfigMinLikelihood fromValue(String value) =>
      switch (value) {
        "LIKELIHOOD_UNSPECIFIED" => .likelihoodUnspecified,
        "VERY_UNLIKELY" => .veryUnlikely,
        "UNLIKELY" => .unlikely,
        "POSSIBLE" => .possible,
        "LIKELY" => .likely,
        "VERY_LIKELY" => .veryLikely,
        _ => throw ArgumentError(
          'Unknown GooglePrivacyDlpV2InspectConfigMinLikelihood value: $value',
        ),
      };
}
