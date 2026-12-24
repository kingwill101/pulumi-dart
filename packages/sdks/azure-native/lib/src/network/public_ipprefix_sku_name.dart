import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of a public IP prefix SKU.
enum PublicIPPrefixSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard");

  static PublicIPPrefixSkuName fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    _ => throw ArgumentError('Unknown PublicIPPrefixSkuName value: $value'),
  };
}
