import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the SecurityType of the virtual machine. EnableTPM and SecureBootEnabled must be set to true for SecurityType to function.
enum SecurityTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  trustedLaunch("TrustedLaunch"),
  confidentialVM("ConfidentialVM");

  static SecurityTypes fromValue(String value) => switch (value) {
    "TrustedLaunch" => .trustedLaunch,
    "ConfidentialVM" => .confidentialVM,
    _ => throw ArgumentError('Unknown SecurityTypes value: $value'),
  };
}
