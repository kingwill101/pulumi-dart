import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the supported variable for group by
enum VariableName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  socketAddr("SocketAddr"),
  geoLocation("GeoLocation"),
  none("None");

  static VariableName fromValue(String value) => switch (value) {
    "SocketAddr" => .socketAddr,
    "GeoLocation" => .geoLocation,
    "None" => .none,
    _ => throw ArgumentError('Unknown VariableName value: $value'),
  };
}
