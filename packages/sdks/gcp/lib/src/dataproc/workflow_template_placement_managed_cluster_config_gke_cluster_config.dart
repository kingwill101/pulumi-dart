// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_template_placement_managed_cluster_config_gke_cluster_config_namespaced_gke_deployment_target.dart';

class const WorkflowTemplatePlacementManagedClusterConfigGkeClusterConfig({
  /// A target for the deployment.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigGkeClusterConfigNamespacedGkeDeploymentTarget?
  >?
  namespacedGkeDeploymentTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespacedGkeDeploymentTarget':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigGkeClusterConfigNamespacedGkeDeploymentTarget,
            Map<String, dynamic>
          >(namespacedGkeDeploymentTarget, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespacedGkeDeploymentTarget: pulumi.decodeOptionalObjectInput(
        map['namespacedGkeDeploymentTarget'],
        WorkflowTemplatePlacementManagedClusterConfigGkeClusterConfigNamespacedGkeDeploymentTarget
            .fromMap,
      ),
    );
  }
}
