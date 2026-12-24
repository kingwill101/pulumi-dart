import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of Nat Gateway SKU.
enum NatGatewaySkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard");

  static NatGatewaySkuName fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    _ => throw ArgumentError('Unknown NatGatewaySkuName value: $value'),
  };
}
