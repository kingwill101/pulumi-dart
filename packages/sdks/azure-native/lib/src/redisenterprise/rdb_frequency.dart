import 'package:pulumi/pulumi.dart' as pulumi;

/// Sets the frequency at which a snapshot of the database is created.
enum RdbFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  value1h("1h"),
  value6h("6h"),
  value12h("12h");

  static RdbFrequency fromValue(String value) => switch (value) {
    "1h" => .value1h,
    "6h" => .value6h,
    "12h" => .value12h,
    _ => throw ArgumentError('Unknown RdbFrequency value: $value'),
  };
}
