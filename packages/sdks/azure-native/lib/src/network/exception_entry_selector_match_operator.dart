import 'package:pulumi/pulumi.dart' as pulumi;

/// When the matchVariable points to a key-value pair (e.g, RequestHeader), this operates on the selector
enum ExceptionEntrySelectorMatchOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEquals("Equals"),
  valueContains("Contains"),
  valueStartsWith("StartsWith"),
  valueEndsWith("EndsWith");

  static ExceptionEntrySelectorMatchOperator fromValue(String value) =>
      switch (value) {
        "Equals" => .valueEquals,
        "Contains" => .valueContains,
        "StartsWith" => .valueStartsWith,
        "EndsWith" => .valueEndsWith,
        _ => throw ArgumentError(
          'Unknown ExceptionEntrySelectorMatchOperator value: $value',
        ),
      };
}
