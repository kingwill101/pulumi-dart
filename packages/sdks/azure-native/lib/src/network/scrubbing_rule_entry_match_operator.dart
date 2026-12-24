import 'package:pulumi/pulumi.dart' as pulumi;

/// When matchVariable is a collection, operate on the selector to specify which elements in the collection this rule applies to.
enum ScrubbingRuleEntryMatchOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEquals("Equals"),
  valueEqualsAny("EqualsAny");

  static ScrubbingRuleEntryMatchOperator fromValue(String value) =>
      switch (value) {
        "Equals" => .valueEquals,
        "EqualsAny" => .valueEqualsAny,
        _ => throw ArgumentError(
          'Unknown ScrubbingRuleEntryMatchOperator value: $value',
        ),
      };
}
