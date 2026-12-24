// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Read/write requests are routed to the nearest cluster in the instance, and will fail over to the nearest cluster that is available in the event of transient errors or delays. Clusters in a region are considered equidistant. Choosing this option sacrifices read-your-writes consistency to improve availability.
class const MultiClusterRoutingUseAnyResponse({
  /// The set of clusters to route to. The order is ignored; clusters will be tried in order of distance. If left empty, all clusters are eligible.
  required final pulumi.Input<List<String>> clusterIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clusterIds': clusterIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterIds: pulumi.decodeInput(
        map['clusterIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
