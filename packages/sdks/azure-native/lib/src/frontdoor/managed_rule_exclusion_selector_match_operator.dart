import 'package:pulumi/pulumi.dart' as pulumi;

/// Comparison operator to apply to the selector when specifying which elements in the collection this exclusion applies to.
enum ManagedRuleExclusionSelectorMatchOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  equals("Equals"),
  contains("Contains"),
  startsWith("StartsWith"),
  endsWith("EndsWith"),
  equalsAny("EqualsAny");

  static ManagedRuleExclusionSelectorMatchOperator fromValue(String value) =>
      switch (value) {
        "Equals" => .equals,
        "Contains" => .contains,
        "StartsWith" => .startsWith,
        "EndsWith" => .endsWith,
        "EqualsAny" => .equalsAny,
        _ => throw ArgumentError(
          'Unknown ManagedRuleExclusionSelectorMatchOperator value: $value',
        ),
      };
}
