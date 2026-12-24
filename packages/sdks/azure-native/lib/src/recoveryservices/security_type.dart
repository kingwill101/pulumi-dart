import 'package:pulumi/pulumi.dart' as pulumi;

/// The target VM security type.
enum SecurityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueTrustedLaunch("TrustedLaunch"),
  valueConfidentialVM("ConfidentialVM");

  static SecurityType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "TrustedLaunch" => .valueTrustedLaunch,
    "ConfidentialVM" => .valueConfidentialVM,
    _ => throw ArgumentError('Unknown SecurityType value: $value'),
  };
}
