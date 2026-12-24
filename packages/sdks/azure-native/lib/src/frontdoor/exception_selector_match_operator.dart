import 'package:pulumi/pulumi.dart' as pulumi;

/// Comparison operator to apply to the selector when specifying which elements
/// in the collection this exception applies to.
enum ExceptionSelectorMatchOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  equals("Equals");

  static ExceptionSelectorMatchOperator fromValue(String value) =>
      switch (value) {
        "Equals" => .equals,
        _ => throw ArgumentError(
          'Unknown ExceptionSelectorMatchOperator value: $value',
        ),
      };
}
