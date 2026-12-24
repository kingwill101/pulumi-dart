import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the SKU name of the account.
enum SkuNameEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  free("Free"),
  basic("Basic");

  static SkuNameEnum fromValue(String value) => switch (value) {
    "Free" => .free,
    "Basic" => .basic,
    _ => throw ArgumentError('Unknown SkuNameEnum value: $value'),
  };
}
