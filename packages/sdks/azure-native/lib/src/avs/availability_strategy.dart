import 'package:pulumi/pulumi.dart' as pulumi;

/// The availability strategy for the private cloud
enum AvailabilityStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  singleZone("SingleZone"),
  dualZone("DualZone");

  static AvailabilityStrategy fromValue(String value) => switch (value) {
    "SingleZone" => .singleZone,
    "DualZone" => .dualZone,
    _ => throw ArgumentError('Unknown AvailabilityStrategy value: $value'),
  };
}
