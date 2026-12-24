import 'package:pulumi/pulumi.dart' as pulumi;

/// Different External storage skus.
enum ExternalStorageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  none("None"),
  anfStandard("AnfStandard"),
  anfPremium("AnfPremium"),
  anfUltra("AnfUltra");

  static ExternalStorageType fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "None" => .none,
    "AnfStandard" => .anfStandard,
    "AnfPremium" => .anfPremium,
    "AnfUltra" => .anfUltra,
    _ => throw ArgumentError('Unknown ExternalStorageType value: $value'),
  };
}
