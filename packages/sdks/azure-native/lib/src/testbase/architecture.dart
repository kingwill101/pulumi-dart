import 'package:pulumi/pulumi.dart' as pulumi;

/// The architecture of a first party application of a Test Base Account.
enum Architecture(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueX86("x86"),
  valueX64("x64"),
  valueArm64("arm64");

  static Architecture fromValue(String value) => switch (value) {
    "x86" => .valueX86,
    "x64" => .valueX64,
    "arm64" => .valueArm64,
    _ => throw ArgumentError('Unknown Architecture value: $value'),
  };
}
