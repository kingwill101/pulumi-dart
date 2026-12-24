import 'package:pulumi/pulumi.dart' as pulumi;

/// The traffic routing method of the Traffic Manager profile.
enum TrafficRoutingMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  performance("Performance"),
  priority("Priority"),
  weighted("Weighted"),
  geographic("Geographic"),
  multiValue("MultiValue"),
  subnet("Subnet");

  static TrafficRoutingMethod fromValue(String value) => switch (value) {
    "Performance" => .performance,
    "Priority" => .priority,
    "Weighted" => .weighted,
    "Geographic" => .geographic,
    "MultiValue" => .multiValue,
    "Subnet" => .subnet,
    _ => throw ArgumentError('Unknown TrafficRoutingMethod value: $value'),
  };
}
