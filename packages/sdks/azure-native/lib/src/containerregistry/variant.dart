import 'package:pulumi/pulumi.dart' as pulumi;

/// Variant of the CPU.
enum Variant(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueV6("v6"),
  valueV7("v7"),
  valueV8("v8");

  static Variant fromValue(String value) => switch (value) {
    "v6" => .valueV6,
    "v7" => .valueV7,
    "v8" => .valueV8,
    _ => throw ArgumentError('Unknown Variant value: $value'),
  };
}
