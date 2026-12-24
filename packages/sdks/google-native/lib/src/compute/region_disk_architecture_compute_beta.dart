import 'package:pulumi/pulumi.dart' as pulumi;

/// The architecture of the disk. Valid values are ARM64 or X86_64.
enum RegionDiskArchitectureComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  architectureUnspecified("ARCHITECTURE_UNSPECIFIED"),
  arm64("ARM64"),
  x8664("X86_64");

  static RegionDiskArchitectureComputeBeta fromValue(String value) =>
      switch (value) {
        "ARCHITECTURE_UNSPECIFIED" => .architectureUnspecified,
        "ARM64" => .arm64,
        "X86_64" => .x8664,
        _ => throw ArgumentError(
          'Unknown RegionDiskArchitectureComputeBeta value: $value',
        ),
      };
}
