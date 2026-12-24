import 'package:pulumi/pulumi.dart' as pulumi;

/// The cloud that the recommendation is supported on.
enum RecommendationSupportedClouds(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azure("Azure"),
  aWS("AWS"),
  gCP("GCP");

  static RecommendationSupportedClouds fromValue(String value) =>
      switch (value) {
        "Azure" => .azure,
        "AWS" => .aWS,
        "GCP" => .gCP,
        _ => throw ArgumentError(
          'Unknown RecommendationSupportedClouds value: $value',
        ),
      };
}
