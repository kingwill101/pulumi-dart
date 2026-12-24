import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU family name
enum SkuFamily(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  a("A");

  static SkuFamily fromValue(String value) => switch (value) {
    "A" => .a,
    _ => throw ArgumentError('Unknown SkuFamily value: $value'),
  };
}
