import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the SecurityType of the virtual machine. It has to be set to any specified value to enable UefiSettings. The default behavior is: UefiSettings will not be enabled unless this property is set and is not Standard. If not specified, Standard will be returned starting api version 2025-11-01.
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
