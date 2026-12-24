import 'package:pulumi/pulumi.dart' as pulumi;

/// License kind
enum LicenseKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  vmwareFirewall("VmwareFirewall");

  static LicenseKind fromValue(String value) => switch (value) {
    "VmwareFirewall" => .vmwareFirewall,
    _ => throw ArgumentError('Unknown LicenseKind value: $value'),
  };
}
