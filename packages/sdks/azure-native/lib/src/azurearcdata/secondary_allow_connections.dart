import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether the secondary replica should allow all connections, no connections, or only ReadOnly connections.
enum SecondaryAllowConnections(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNO("NO"),
  valueALL("ALL"),
  valueREADONLY("READ_ONLY");

  static SecondaryAllowConnections fromValue(String value) => switch (value) {
    "NO" => .valueNO,
    "ALL" => .valueALL,
    "READ_ONLY" => .valueREADONLY,
    _ => throw ArgumentError('Unknown SecondaryAllowConnections value: $value'),
  };
}
