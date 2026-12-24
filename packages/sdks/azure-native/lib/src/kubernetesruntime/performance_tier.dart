import 'package:pulumi/pulumi.dart' as pulumi;

/// Performance tier
enum PerformanceTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  undefined("Undefined"),
  basic("Basic"),
  standard("Standard"),
  premium("Premium"),
  ultra("Ultra");

  static PerformanceTier fromValue(String value) => switch (value) {
    "Undefined" => .undefined,
    "Basic" => .basic,
    "Standard" => .standard,
    "Premium" => .premium,
    "Ultra" => .ultra,
    _ => throw ArgumentError('Unknown PerformanceTier value: $value'),
  };
}
