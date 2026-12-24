import 'package:pulumi/pulumi.dart' as pulumi;

/// The OS architecture.
enum Architecture(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAmd64("amd64"),
  valueX86("x86"),
  value386("386"),
  valueArm("arm"),
  valueArm64("arm64");

  static Architecture fromValue(String value) => switch (value) {
    "amd64" => .valueAmd64,
    "x86" => .valueX86,
    "386" => .value386,
    "arm" => .valueArm,
    "arm64" => .valueArm64,
    _ => throw ArgumentError('Unknown Architecture value: $value'),
  };
}
