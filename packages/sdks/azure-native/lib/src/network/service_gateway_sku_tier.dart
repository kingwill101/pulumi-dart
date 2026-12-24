import 'package:pulumi/pulumi.dart' as pulumi;

/// Tier of a service gateway SKU.
enum ServiceGatewaySkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  regional("Regional");

  static ServiceGatewaySkuTier fromValue(String value) => switch (value) {
    "Regional" => .regional,
    _ => throw ArgumentError('Unknown ServiceGatewaySkuTier value: $value'),
  };
}
