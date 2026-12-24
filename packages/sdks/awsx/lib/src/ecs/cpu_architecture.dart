import 'package:pulumi/pulumi.dart' as pulumi;

enum CpuArchitecture(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  x8664("X86_64"),
  aRM64("ARM64");

  static CpuArchitecture fromValue(String value) => switch (value) {
    "X86_64" => .x8664,
    "ARM64" => .aRM64,
    _ => throw ArgumentError('Unknown CpuArchitecture value: $value'),
  };
}
