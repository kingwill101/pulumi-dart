import 'package:pulumi/pulumi.dart' as pulumi;

/// CPU architecture supported by an OS disk.
enum Architecture(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  x64("x64"),
  arm64("Arm64");

  static Architecture fromValue(String value) => switch (value) {
    "x64" => .x64,
    "Arm64" => .arm64,
    _ => throw ArgumentError('Unknown Architecture value: $value'),
  };
}
