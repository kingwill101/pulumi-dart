import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of item included in the filter. Currently only 'AgentAddress' is supported.
enum ConnectionMonitorEndpointFilterItemType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAgentAddress("AgentAddress");

  static ConnectionMonitorEndpointFilterItemType fromValue(String value) =>
      switch (value) {
        "AgentAddress" => .valueAgentAddress,
        _ => throw ArgumentError(
          'Unknown ConnectionMonitorEndpointFilterItemType value: $value',
        ),
      };
}
