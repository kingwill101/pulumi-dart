import 'package:pulumi/pulumi.dart' as pulumi;

/// ProtectionLevel to use when creating a CryptoKeyVersion based on this template. Immutable. Defaults to SOFTWARE.
enum CryptoKeyVersionTemplateProtectionLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  protectionLevelUnspecified("PROTECTION_LEVEL_UNSPECIFIED"),
  software("SOFTWARE"),
  hsm("HSM"),
  external("EXTERNAL"),
  externalVpc("EXTERNAL_VPC");

  static CryptoKeyVersionTemplateProtectionLevel fromValue(String value) =>
      switch (value) {
        "PROTECTION_LEVEL_UNSPECIFIED" => .protectionLevelUnspecified,
        "SOFTWARE" => .software,
        "HSM" => .hsm,
        "EXTERNAL" => .external,
        "EXTERNAL_VPC" => .externalVpc,
        _ => throw ArgumentError(
          'Unknown CryptoKeyVersionTemplateProtectionLevel value: $value',
        ),
      };
}
