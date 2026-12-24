import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes operator to be matched
enum RemoteAddressOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  any("Any"),
  iPMatch("IPMatch"),
  geoMatch("GeoMatch");

  static RemoteAddressOperator fromValue(String value) => switch (value) {
    "Any" => .any,
    "IPMatch" => .iPMatch,
    "GeoMatch" => .geoMatch,
    _ => throw ArgumentError('Unknown RemoteAddressOperator value: $value'),
  };
}
