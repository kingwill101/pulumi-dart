import 'package:pulumi/pulumi.dart' as pulumi;

/// The SQL network architecture for the instance.
enum InstanceSqlNetworkArchitectureSqladminV1beta4(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  sqlNetworkArchitectureUnspecified("SQL_NETWORK_ARCHITECTURE_UNSPECIFIED"),
  newNetworkArchitecture("NEW_NETWORK_ARCHITECTURE"),
  oldNetworkArchitecture("OLD_NETWORK_ARCHITECTURE");

  static InstanceSqlNetworkArchitectureSqladminV1beta4 fromValue(
    String value,
  ) => switch (value) {
    "SQL_NETWORK_ARCHITECTURE_UNSPECIFIED" =>
      .sqlNetworkArchitectureUnspecified,
    "NEW_NETWORK_ARCHITECTURE" => .newNetworkArchitecture,
    "OLD_NETWORK_ARCHITECTURE" => .oldNetworkArchitecture,
    _ => throw ArgumentError(
      'Unknown InstanceSqlNetworkArchitectureSqladminV1beta4 value: $value',
    ),
  };
}
