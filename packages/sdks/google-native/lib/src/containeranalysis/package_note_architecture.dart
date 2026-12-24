import 'package:pulumi/pulumi.dart' as pulumi;

/// The CPU architecture for which packages in this distribution channel were built. Architecture will be blank for language packages.
enum PackageNoteArchitecture(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  architectureUnspecified("ARCHITECTURE_UNSPECIFIED"),
  x86("X86"),
  x64("X64");

  static PackageNoteArchitecture fromValue(String value) => switch (value) {
    "ARCHITECTURE_UNSPECIFIED" => .architectureUnspecified,
    "X86" => .x86,
    "X64" => .x64,
    _ => throw ArgumentError('Unknown PackageNoteArchitecture value: $value'),
  };
}
