import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines how replicas are placed across availability zones.
enum ZonePlacementPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  strict("Strict"),
  bestEffort("BestEffort");

  static ZonePlacementPolicy fromValue(String value) => switch (value) {
    "Strict" => .strict,
    "BestEffort" => .bestEffort,
    _ => throw ArgumentError('Unknown ZonePlacementPolicy value: $value'),
  };
}
