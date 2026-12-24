import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the SKU for Azure Dev Spaces Controller.
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueS1("S1");

  static SkuName fromValue(String value) => switch (value) {
    "S1" => .valueS1,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
