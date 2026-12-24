import 'package:pulumi/pulumi.dart' as pulumi;

/// Workload discovery source.
enum DiscoverySource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  appliance("Appliance"),
  import("Import");

  static DiscoverySource fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Appliance" => .appliance,
    "Import" => .import,
    _ => throw ArgumentError('Unknown DiscoverySource value: $value'),
  };
}
