import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ArchitectureValues(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  arm64("arm64"),
  arm64Mac("arm64_mac"),
  i386("i386"),
  x8664("x86_64"),
  x8664Mac("x86_64_mac");

  static ArchitectureValues fromValue(String value) => switch (value) {
    "arm64" => .arm64,
    "arm64_mac" => .arm64Mac,
    "i386" => .i386,
    "x86_64" => .x8664,
    "x86_64_mac" => .x8664Mac,
    _ => throw ArgumentError('Unknown ArchitectureValues value: $value'),
  };
}
