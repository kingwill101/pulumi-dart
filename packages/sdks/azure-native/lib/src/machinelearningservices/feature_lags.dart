import 'package:pulumi/pulumi.dart' as pulumi;

/// Flag for generating lags for the numeric features.
enum FeatureLags(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  auto("Auto");

  static FeatureLags fromValue(String value) => switch (value) {
    "None" => .none,
    "Auto" => .auto,
    _ => throw ArgumentError('Unknown FeatureLags value: $value'),
  };
}
