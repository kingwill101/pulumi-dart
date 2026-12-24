import 'package:pulumi/pulumi.dart' as pulumi;

enum InstanceSqlNetworkArchitecture(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sqlNetworkArchitectureUnspecified("SQL_NETWORK_ARCHITECTURE_UNSPECIFIED"),
  newNetworkArchitecture("NEW_NETWORK_ARCHITECTURE"),
  oldNetworkArchitecture("OLD_NETWORK_ARCHITECTURE");

  static InstanceSqlNetworkArchitecture fromValue(String value) =>
      switch (value) {
        "SQL_NETWORK_ARCHITECTURE_UNSPECIFIED" =>
          .sqlNetworkArchitectureUnspecified,
        "NEW_NETWORK_ARCHITECTURE" => .newNetworkArchitecture,
        "OLD_NETWORK_ARCHITECTURE" => .oldNetworkArchitecture,
        _ => throw ArgumentError(
          'Unknown InstanceSqlNetworkArchitecture value: $value',
        ),
      };
}
