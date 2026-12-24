import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether the primary replica should allow all connections or only READ_WRITE connections (disallowing ReadOnly connections)
enum PrimaryAllowConnections(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueALL("ALL"),
  valueREADWRITE("READ_WRITE");

  static PrimaryAllowConnections fromValue(String value) => switch (value) {
    "ALL" => .valueALL,
    "READ_WRITE" => .valueREADWRITE,
    _ => throw ArgumentError('Unknown PrimaryAllowConnections value: $value'),
  };
}
