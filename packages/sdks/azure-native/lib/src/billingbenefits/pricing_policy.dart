import 'package:pulumi/pulumi.dart' as pulumi;

/// Supported values: Protected, Locked
enum PricingPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  protected("Protected"),
  locked("Locked");

  static PricingPolicy fromValue(String value) => switch (value) {
    "Protected" => .protected,
    "Locked" => .locked,
    _ => throw ArgumentError('Unknown PricingPolicy value: $value'),
  };
}
