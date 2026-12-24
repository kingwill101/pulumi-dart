import 'package:pulumi/pulumi.dart' as pulumi;

/// The operator to use for comparison.
enum BudgetOperatorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  in_("In");

  static BudgetOperatorType fromValue(String value) => switch (value) {
    "In" => .in_,
    _ => throw ArgumentError('Unknown BudgetOperatorType value: $value'),
  };
}
