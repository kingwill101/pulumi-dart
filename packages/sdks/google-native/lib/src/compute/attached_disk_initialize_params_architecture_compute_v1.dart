import 'package:pulumi/pulumi.dart' as pulumi;

/// The architecture of the attached disk. Valid values are arm64 or x86_64.
enum AttachedDiskInitializeParamsArchitectureComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  architectureUnspecified("ARCHITECTURE_UNSPECIFIED"),
  arm64("ARM64"),
  x8664("X86_64");

  static AttachedDiskInitializeParamsArchitectureComputeV1 fromValue(
    String value,
  ) => switch (value) {
    "ARCHITECTURE_UNSPECIFIED" => .architectureUnspecified,
    "ARM64" => .arm64,
    "X86_64" => .x8664,
    _ => throw ArgumentError(
      'Unknown AttachedDiskInitializeParamsArchitectureComputeV1 value: $value',
    ),
  };
}
