import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum to determine the job tier.
enum JobTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  null_("Null"),
  spot("Spot"),
  basic("Basic"),
  standard("Standard"),
  premium("Premium");

  static JobTier fromValue(String value) => switch (value) {
    "Null" => .null_,
    "Spot" => .spot,
    "Basic" => .basic,
    "Standard" => .standard,
    "Premium" => .premium,
    _ => throw ArgumentError('Unknown JobTier value: $value'),
  };
}
