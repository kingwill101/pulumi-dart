import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether to add all recommended signals to the discovered entities.
enum DiscoveryRuleRecommendedSignalsBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static DiscoveryRuleRecommendedSignalsBehavior fromValue(String value) =>
      switch (value) {
        "Enabled" => .enabled,
        "Disabled" => .disabled,
        _ => throw ArgumentError(
          'Unknown DiscoveryRuleRecommendedSignalsBehavior value: $value',
        ),
      };
}
