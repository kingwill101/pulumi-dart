import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of a service gateway SKU.
enum ServiceGatewaySkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("Standard");

  static ServiceGatewaySkuName fromValue(String value) => switch (value) {
    "Standard" => .standard,
    _ => throw ArgumentError('Unknown ServiceGatewaySkuName value: $value'),
  };
}
