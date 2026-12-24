import 'package:pulumi/pulumi.dart' as pulumi;

/// Field Deprecated. The field was previously optional, now it will have no defined behavior and will be ignored. The network plugin type for Hybrid AKS.
enum HybridAksPluginType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDPDK("DPDK"),
  valueSRIOV("SRIOV"),
  valueOSDevice("OSDevice");

  static HybridAksPluginType fromValue(String value) => switch (value) {
    "DPDK" => .valueDPDK,
    "SRIOV" => .valueSRIOV,
    "OSDevice" => .valueOSDevice,
    _ => throw ArgumentError('Unknown HybridAksPluginType value: $value'),
  };
}
