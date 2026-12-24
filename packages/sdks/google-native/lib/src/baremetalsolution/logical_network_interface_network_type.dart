import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of network.
enum LogicalNetworkInterfaceNetworkType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  client("CLIENT"),
  private("PRIVATE");

  static LogicalNetworkInterfaceNetworkType fromValue(String value) =>
      switch (value) {
        "TYPE_UNSPECIFIED" => .typeUnspecified,
        "CLIENT" => .client,
        "PRIVATE" => .private,
        _ => throw ArgumentError(
          'Unknown LogicalNetworkInterfaceNetworkType value: $value',
        ),
      };
}
