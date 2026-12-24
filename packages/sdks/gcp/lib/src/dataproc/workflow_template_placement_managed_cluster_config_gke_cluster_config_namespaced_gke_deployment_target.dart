// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowTemplatePlacementManagedClusterConfigGkeClusterConfigNamespacedGkeDeploymentTarget({
  /// A namespace within the GKE cluster to deploy into.
  final pulumi.Input<String?>? clusterNamespace,

  /// The target GKE cluster to deploy to. Format: 'projects/{project}/locations/{location}/clusters/{cluster_id}'
  final pulumi.Input<String?>? targetGkeCluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterNamespace': ?clusterNamespace,
      'targetGkeCluster': ?targetGkeCluster,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterNamespace: pulumi.decodeOptionalInput(
        map['clusterNamespace'],
        pulumi.decodeString,
      ),
      targetGkeCluster: pulumi.decodeOptionalInput(
        map['targetGkeCluster'],
        pulumi.decodeString,
      ),
    );
  }
}
