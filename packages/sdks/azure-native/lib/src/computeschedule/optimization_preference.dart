import 'package:pulumi/pulumi.dart' as pulumi;

/// Details that could optimize the user's request
enum OptimizationPreference(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cost("Cost"),
  availability("Availability"),
  costAvailabilityBalanced("CostAvailabilityBalanced");

  static OptimizationPreference fromValue(String value) => switch (value) {
    "Cost" => .cost,
    "Availability" => .availability,
    "CostAvailabilityBalanced" => .costAvailabilityBalanced,
    _ => throw ArgumentError('Unknown OptimizationPreference value: $value'),
  };
}
