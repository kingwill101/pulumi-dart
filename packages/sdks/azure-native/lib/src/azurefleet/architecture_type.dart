import 'package:pulumi/pulumi.dart' as pulumi;

/// Architecture types supported by Azure VMs.
enum ArchitectureType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aRM64("ARM64"),
  x64("X64");

  static ArchitectureType fromValue(String value) => switch (value) {
    "ARM64" => .aRM64,
    "X64" => .x64,
    _ => throw ArgumentError('Unknown ArchitectureType value: $value'),
  };
}
