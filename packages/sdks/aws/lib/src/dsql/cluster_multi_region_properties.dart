// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterMultiRegionProperties({
  /// List of DSQL Cluster ARNs peered to this cluster.
  final pulumi.Input<List<String>?>? clusters,

  /// Witness region for the multi-region clusters. Setting this makes this cluster a multi-region cluster. Changing it recreates the resource.
  final pulumi.Input<String?>? witnessRegion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusters': ?clusters,
      'witnessRegion': ?witnessRegion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusters: pulumi.decodeOptionalInput(
        map['clusters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      witnessRegion: pulumi.decodeOptionalInput(
        map['witnessRegion'],
        pulumi.decodeString,
      ),
    );
  }
}
