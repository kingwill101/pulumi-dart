import 'package:pulumi/pulumi.dart' as pulumi;

/// The required feature policy.
enum FeaturesPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  any("Any"),
  all("All");

  static FeaturesPolicy fromValue(String value) => switch (value) {
    "Any" => .any,
    "All" => .all,
    _ => throw ArgumentError('Unknown FeaturesPolicy value: $value'),
  };
}
