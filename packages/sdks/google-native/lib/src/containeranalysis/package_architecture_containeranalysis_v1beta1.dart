import 'package:pulumi/pulumi.dart' as pulumi;

/// The CPU architecture for which packages in this distribution channel were built. Architecture will be blank for language packages.
enum PackageArchitectureContaineranalysisV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  architectureUnspecified("ARCHITECTURE_UNSPECIFIED"),
  x86("X86"),
  x64("X64");

  static PackageArchitectureContaineranalysisV1beta1 fromValue(String value) =>
      switch (value) {
        "ARCHITECTURE_UNSPECIFIED" => .architectureUnspecified,
        "X86" => .x86,
        "X64" => .x64,
        _ => throw ArgumentError(
          'Unknown PackageArchitectureContaineranalysisV1beta1 value: $value',
        ),
      };
}
