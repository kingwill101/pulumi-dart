import 'package:pulumi/pulumi.dart' as pulumi;

/// Sku name
enum ElasticSanSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  premiumLRS("Premium_LRS"),
  premiumZRS("Premium_ZRS");

  static ElasticSanSkuName fromValue(String value) => switch (value) {
    "Premium_LRS" => .premiumLRS,
    "Premium_ZRS" => .premiumZRS,
    _ => throw ArgumentError('Unknown ElasticSanSkuName value: $value'),
  };
}
