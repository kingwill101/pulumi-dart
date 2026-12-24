import 'package:pulumi/pulumi.dart' as pulumi;

/// Multiregion routing methods.
enum RoutingMethods(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePriority("Priority"),
  valueWeighted("Weighted"),
  valuePerformance("Performance");

  static RoutingMethods fromValue(String value) => switch (value) {
    "Priority" => .valuePriority,
    "Weighted" => .valueWeighted,
    "Performance" => .valuePerformance,
    _ => throw ArgumentError('Unknown RoutingMethods value: $value'),
  };
}
