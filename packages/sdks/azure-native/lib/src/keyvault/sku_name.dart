import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU name to specify whether the key vault is a standard vault or a premium vault.
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("standard"),
  valuePremium("premium");

  static SkuName fromValue(String value) => switch (value) {
    "standard" => .valueStandard,
    "premium" => .valuePremium,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
