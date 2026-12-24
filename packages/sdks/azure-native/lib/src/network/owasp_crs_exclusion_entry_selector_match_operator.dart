import 'package:pulumi/pulumi.dart' as pulumi;

/// When matchVariable is a collection, operate on the selector to specify which elements in the collection this exclusion applies to.
enum OwaspCrsExclusionEntrySelectorMatchOperator(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueEquals("Equals"),
  valueContains("Contains"),
  valueStartsWith("StartsWith"),
  valueEndsWith("EndsWith"),
  valueEqualsAny("EqualsAny");

  static OwaspCrsExclusionEntrySelectorMatchOperator fromValue(String value) =>
      switch (value) {
        "Equals" => .valueEquals,
        "Contains" => .valueContains,
        "StartsWith" => .valueStartsWith,
        "EndsWith" => .valueEndsWith,
        "EqualsAny" => .valueEqualsAny,
        _ => throw ArgumentError(
          'Unknown OwaspCrsExclusionEntrySelectorMatchOperator value: $value',
        ),
      };
}
