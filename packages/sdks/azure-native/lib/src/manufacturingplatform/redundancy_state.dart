import 'package:pulumi/pulumi.dart' as pulumi;

/// Zone redundancy state for resources
enum RedundancyState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  zonal("Zonal"),
  none("None");

  static RedundancyState fromValue(String value) => switch (value) {
    "Zonal" => .zonal,
    "None" => .none,
    _ => throw ArgumentError('Unknown RedundancyState value: $value'),
  };
}
