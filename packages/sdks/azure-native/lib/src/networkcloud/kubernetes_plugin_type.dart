import 'package:pulumi/pulumi.dart' as pulumi;

/// The indicator of how this network will be utilized by the Kubernetes cluster.
enum KubernetesPluginType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDPDK("DPDK"),
  valueSRIOV("SRIOV"),
  valueOSDevice("OSDevice"),
  valueMACVLAN("MACVLAN"),
  valueIPVLAN("IPVLAN");

  static KubernetesPluginType fromValue(String value) => switch (value) {
    "DPDK" => .valueDPDK,
    "SRIOV" => .valueSRIOV,
    "OSDevice" => .valueOSDevice,
    "MACVLAN" => .valueMACVLAN,
    "IPVLAN" => .valueIPVLAN,
    _ => throw ArgumentError('Unknown KubernetesPluginType value: $value'),
  };
}
