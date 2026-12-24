import 'package:pulumi/pulumi.dart' as pulumi;

/// Recommendation status. When the recommendation status is disabled recommendations are not generated.
enum RecommendationConfigStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static RecommendationConfigStatus fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError(
      'Unknown RecommendationConfigStatus value: $value',
    ),
  };
}
