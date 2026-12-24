import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU family to use. Valid values: (C, P). (C = Basic/Standard, P = Premium).
enum SkuFamily(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  c("C"),
  p("P");

  static SkuFamily fromValue(String value) => switch (value) {
    "C" => .c,
    "P" => .p,
    _ => throw ArgumentError('Unknown SkuFamily value: $value'),
  };
}
