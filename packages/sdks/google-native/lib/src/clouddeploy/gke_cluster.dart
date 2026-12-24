// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information specifying a GKE Cluster.
class const GkeCluster({
  /// Information specifying a GKE Cluster. Format is `projects/{project_id}/locations/{location_id}/clusters/{cluster_id}`.
  final pulumi.Input<String?>? cluster,

  /// Optional. If true, `cluster` is accessed using the private IP address of the control plane endpoint. Otherwise, the default IP address of the control plane endpoint is used. The default IP address is the private IP address for clusters with private control-plane endpoints and the public IP address otherwise. Only specify this option when `cluster` is a [private GKE cluster](https://cloud.google.com/kubernetes-engine/docs/concepts/private-cluster-concept).
  final pulumi.Input<bool?>? internalIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cluster': ?cluster, 'internalIp': ?internalIp};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cluster: pulumi.decodeOptionalInput(map['cluster'], pulumi.decodeString),
      internalIp: pulumi.decodeOptionalInput(
        map['internalIp'],
        pulumi.decodeBool,
      ),
    );
  }
}
