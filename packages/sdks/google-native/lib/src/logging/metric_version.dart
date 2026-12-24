import 'package:pulumi/pulumi.dart' as pulumi;

/// Deprecated. The API version that created or updated this metric. The v2 format is used by default and cannot be changed.
enum MetricVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  v2("V2"),
  v1("V1");

  static MetricVersion fromValue(String value) => switch (value) {
    "V2" => .v2,
    "V1" => .v1,
    _ => throw ArgumentError('Unknown MetricVersion value: $value'),
  };
}
