import 'package:pulumi/pulumi.dart' as pulumi;

/// The operator to use for comparison.
enum BudgetOperatorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIn("In");

  static BudgetOperatorType fromValue(String value) => switch (value) {
    "In" => .valueIn,
    _ => throw ArgumentError('Unknown BudgetOperatorType value: $value'),
  };
}
