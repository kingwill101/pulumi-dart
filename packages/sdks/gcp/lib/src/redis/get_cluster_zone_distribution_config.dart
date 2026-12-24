// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterZoneDistributionConfig({
  /// The exact list of zones where the cluster currently has active VMs.
  required final pulumi.Input<List<String>> activeZones,

  /// Immutable. The mode for zone distribution for Memorystore Redis cluster.
  /// If not provided, MULTI_ZONE will be used as default Possible values: ["MULTI_ZONE", "SINGLE_ZONE"]
  required final pulumi.Input<String> mode,

  /// Immutable. The zone for single zone Memorystore Redis cluster.
  required final pulumi.Input<String> zone,

  /// Specify the zones of a multi-zone cluster where Redis Cluster
  /// allocates resources. This flag isn't applicable for single-zone clusters.
  required final pulumi.Input<List<String>> zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeZones': activeZones,
      'mode': mode,
      'zone': zone,
      'zones': zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeZones: pulumi.decodeInput(
        map['activeZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
      zones: pulumi.decodeInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
