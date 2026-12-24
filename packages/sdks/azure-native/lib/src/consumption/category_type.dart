import 'package:pulumi/pulumi.dart' as pulumi;

/// The category of the budget, whether the budget tracks cost or usage.
enum CategoryType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cost("Cost");

  static CategoryType fromValue(String value) => switch (value) {
    "Cost" => .cost,
    _ => throw ArgumentError('Unknown CategoryType value: $value'),
  };
}
