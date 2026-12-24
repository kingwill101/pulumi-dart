import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom image security type.
enum ImageSecurityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valueTrustedLaunch("TrustedLaunch");

  static ImageSecurityType fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "TrustedLaunch" => .valueTrustedLaunch,
    _ => throw ArgumentError('Unknown ImageSecurityType value: $value'),
  };
}
