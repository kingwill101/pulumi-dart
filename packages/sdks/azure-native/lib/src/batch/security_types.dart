import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the SecurityType of the virtual machine. It has to be set to any specified value to enable UefiSettings.
enum SecurityTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  trustedLaunch("trustedLaunch"),
  confidentialVM("confidentialVM");

  static SecurityTypes fromValue(String value) => switch (value) {
    "trustedLaunch" => .trustedLaunch,
    "confidentialVM" => .confidentialVM,
    _ => throw ArgumentError('Unknown SecurityTypes value: $value'),
  };
}
