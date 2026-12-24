import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the security type of the nodeType. Only Standard and TrustedLaunch are currently supported
enum SecurityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrustedLaunch("TrustedLaunch"),
  valueStandard("Standard");

  static SecurityType fromValue(String value) => switch (value) {
    "TrustedLaunch" => .valueTrustedLaunch,
    "Standard" => .valueStandard,
    _ => throw ArgumentError('Unknown SecurityType value: $value'),
  };
}
