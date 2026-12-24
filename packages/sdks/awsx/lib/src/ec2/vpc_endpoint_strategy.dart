import 'package:pulumi/pulumi.dart' as pulumi;

/// Strategy for applying VPC endpoint specs.
enum VpcEndpointStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLegacy("Legacy"),
  valueAuto("Auto");

  static VpcEndpointStrategy fromValue(String value) => switch (value) {
    "Legacy" => .valueLegacy,
    "Auto" => .valueAuto,
    _ => throw ArgumentError('Unknown VpcEndpointStrategy value: $value'),
  };
}
