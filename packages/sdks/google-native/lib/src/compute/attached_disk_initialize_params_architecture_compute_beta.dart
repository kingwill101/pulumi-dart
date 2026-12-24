import 'package:pulumi/pulumi.dart' as pulumi;

/// The architecture of the attached disk. Valid values are arm64 or x86_64.
enum AttachedDiskInitializeParamsArchitectureComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  architectureUnspecified("ARCHITECTURE_UNSPECIFIED"),
  arm64("ARM64"),
  x8664("X86_64");

  static AttachedDiskInitializeParamsArchitectureComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "ARCHITECTURE_UNSPECIFIED" => .architectureUnspecified,
    "ARM64" => .arm64,
    "X86_64" => .x8664,
    _ => throw ArgumentError(
      'Unknown AttachedDiskInitializeParamsArchitectureComputeBeta value: $value',
    ),
  };
}
