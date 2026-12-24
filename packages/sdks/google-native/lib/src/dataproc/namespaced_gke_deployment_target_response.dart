// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Deprecated. Used only for the deprecated beta. A full, namespace-isolated deployment target for an existing GKE cluster.
class const NamespacedGkeDeploymentTargetResponse({
  /// Optional. A namespace within the GKE cluster to deploy into.
  required final pulumi.Input<String> clusterNamespace,

  /// Optional. The target GKE cluster to deploy to. Format: 'projects/{project}/locations/{location}/clusters/{cluster_id}'
  required final pulumi.Input<String> targetGkeCluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterNamespace': clusterNamespace,
      'targetGkeCluster': targetGkeCluster,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterNamespace: pulumi.decodeInput(
        map['clusterNamespace'],
        pulumi.decodeString,
      ),
      targetGkeCluster: pulumi.decodeInput(
        map['targetGkeCluster'],
        pulumi.decodeString,
      ),
    );
  }
}
