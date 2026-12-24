import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the sku name.
enum AccountSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("Standard"),
  free("Free");

  static AccountSkuName fromValue(String value) => switch (value) {
    "Standard" => .standard,
    "Free" => .free,
    _ => throw ArgumentError('Unknown AccountSkuName value: $value'),
  };
}
