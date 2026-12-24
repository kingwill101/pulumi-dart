import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of SSIS package location.
enum SsisPackageLocationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sSISDB("SSISDB"),
  file("File"),
  inlinePackage("InlinePackage"),
  packageStore("PackageStore");

  static SsisPackageLocationType fromValue(String value) => switch (value) {
    "SSISDB" => .sSISDB,
    "File" => .file,
    "InlinePackage" => .inlinePackage,
    "PackageStore" => .packageStore,
    _ => throw ArgumentError('Unknown SsisPackageLocationType value: $value'),
  };
}
