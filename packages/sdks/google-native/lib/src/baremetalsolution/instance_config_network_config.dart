import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of network configuration on the instance.
enum InstanceConfigNetworkConfig(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  networkconfigUnspecified("NETWORKCONFIG_UNSPECIFIED"),
  singleVlan("SINGLE_VLAN"),
  multiVlan("MULTI_VLAN");

  static InstanceConfigNetworkConfig fromValue(String value) => switch (value) {
    "NETWORKCONFIG_UNSPECIFIED" => .networkconfigUnspecified,
    "SINGLE_VLAN" => .singleVlan,
    "MULTI_VLAN" => .multiVlan,
    _ => throw ArgumentError(
      'Unknown InstanceConfigNetworkConfig value: $value',
    ),
  };
}
