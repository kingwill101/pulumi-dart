import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines how the stand-by scheme should be provided.
enum ResourcePredictionsProfileType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  manual("Manual"),
  automatic("Automatic");

  static ResourcePredictionsProfileType fromValue(String value) =>
      switch (value) {
        "Manual" => .manual,
        "Automatic" => .automatic,
        _ => throw ArgumentError(
          'Unknown ResourcePredictionsProfileType value: $value',
        ),
      };
}
