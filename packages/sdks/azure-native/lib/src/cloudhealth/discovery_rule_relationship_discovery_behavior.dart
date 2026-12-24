import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether to create relationships between the discovered entities based on a set of built-in rules. These relationships cannot be manually deleted.
enum DiscoveryRuleRelationshipDiscoveryBehavior(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static DiscoveryRuleRelationshipDiscoveryBehavior fromValue(String value) =>
      switch (value) {
        "Enabled" => .enabled,
        "Disabled" => .disabled,
        _ => throw ArgumentError(
          'Unknown DiscoveryRuleRelationshipDiscoveryBehavior value: $value',
        ),
      };
}
