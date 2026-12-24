import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU name of the container registry. Required for registry creation.
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueClassic("Classic"),
  valueBasic("Basic"),
  valueStandard("Standard"),
  valuePremium("Premium");

  static SkuName fromValue(String value) => switch (value) {
    "Classic" => .valueClassic,
    "Basic" => .valueBasic,
    "Standard" => .valueStandard,
    "Premium" => .valuePremium,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
