import 'package:pulumi/pulumi.dart' as pulumi;

/// Operates on the allowed values for the matchVariable
enum ExceptionEntryValueMatchOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEquals("Equals"),
  valueContains("Contains"),
  valueStartsWith("StartsWith"),
  valueEndsWith("EndsWith"),
  valueIPMatch("IPMatch");

  static ExceptionEntryValueMatchOperator fromValue(String value) =>
      switch (value) {
        "Equals" => .valueEquals,
        "Contains" => .valueContains,
        "StartsWith" => .valueStartsWith,
        "EndsWith" => .valueEndsWith,
        "IPMatch" => .valueIPMatch,
        _ => throw ArgumentError(
          'Unknown ExceptionEntryValueMatchOperator value: $value',
        ),
      };
}
