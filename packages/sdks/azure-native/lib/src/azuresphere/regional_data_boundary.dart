import 'package:pulumi/pulumi.dart' as pulumi;

/// Regional data boundary for an image
enum RegionalDataBoundary(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  eU("EU");

  static RegionalDataBoundary fromValue(String value) => switch (value) {
    "None" => .none,
    "EU" => .eU,
    _ => throw ArgumentError('Unknown RegionalDataBoundary value: $value'),
  };
}
