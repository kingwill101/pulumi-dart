import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the SKU, in standard format (such as G2).
enum Name(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueG2("G2");

  static Name fromValue(String value) => switch (value) {
    "G2" => .valueG2,
    _ => throw ArgumentError('Unknown Name value: $value'),
  };
}
