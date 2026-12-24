import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU name
enum AzureSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueS1("S1");

  static AzureSkuName fromValue(String value) => switch (value) {
    "S1" => .valueS1,
    _ => throw ArgumentError('Unknown AzureSkuName value: $value'),
  };
}
