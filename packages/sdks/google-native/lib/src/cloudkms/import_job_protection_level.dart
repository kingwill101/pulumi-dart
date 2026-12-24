import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Immutable. The protection level of the ImportJob. This must match the protection_level of the version_template on the CryptoKey you attempt to import into.
enum ImportJobProtectionLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  protectionLevelUnspecified("PROTECTION_LEVEL_UNSPECIFIED"),
  software("SOFTWARE"),
  hsm("HSM"),
  external("EXTERNAL"),
  externalVpc("EXTERNAL_VPC");

  static ImportJobProtectionLevel fromValue(String value) => switch (value) {
    "PROTECTION_LEVEL_UNSPECIFIED" => .protectionLevelUnspecified,
    "SOFTWARE" => .software,
    "HSM" => .hsm,
    "EXTERNAL" => .external,
    "EXTERNAL_VPC" => .externalVpc,
    _ => throw ArgumentError('Unknown ImportJobProtectionLevel value: $value'),
  };
}
