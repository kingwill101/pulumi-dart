import 'package:pulumi/pulumi.dart' as pulumi;

/// Likelihood to return for this CustomInfoType. This base value can be altered by a detection rule if the finding meets the criteria specified by the rule. Defaults to `VERY_LIKELY` if not specified.
enum GooglePrivacyDlpV2CustomInfoTypeLikelihood(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  likelihoodUnspecified("LIKELIHOOD_UNSPECIFIED"),
  veryUnlikely("VERY_UNLIKELY"),
  unlikely("UNLIKELY"),
  possible("POSSIBLE"),
  likely("LIKELY"),
  veryLikely("VERY_LIKELY");

  static GooglePrivacyDlpV2CustomInfoTypeLikelihood fromValue(String value) =>
      switch (value) {
        "LIKELIHOOD_UNSPECIFIED" => .likelihoodUnspecified,
        "VERY_UNLIKELY" => .veryUnlikely,
        "UNLIKELY" => .unlikely,
        "POSSIBLE" => .possible,
        "LIKELY" => .likely,
        "VERY_LIKELY" => .veryLikely,
        _ => throw ArgumentError(
          'Unknown GooglePrivacyDlpV2CustomInfoTypeLikelihood value: $value',
        ),
      };
}
