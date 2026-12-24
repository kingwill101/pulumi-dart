import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of a public IP address SKU.
enum PublicIPAddressSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasic("Basic"),
  valueStandard("Standard");

  static PublicIPAddressSkuName fromValue(String value) => switch (value) {
    "Basic" => .valueBasic,
    "Standard" => .valueStandard,
    _ => throw ArgumentError('Unknown PublicIPAddressSkuName value: $value'),
  };
}
