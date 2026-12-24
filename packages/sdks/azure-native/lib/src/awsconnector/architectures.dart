import 'package:pulumi/pulumi.dart' as pulumi;

/// Architectures enum
enum Architectures(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  arm64("arm64"),
  x8664("x86_64");

  static Architectures fromValue(String value) => switch (value) {
    "arm64" => .arm64,
    "x86_64" => .x8664,
    _ => throw ArgumentError('Unknown Architectures value: $value'),
  };
}
