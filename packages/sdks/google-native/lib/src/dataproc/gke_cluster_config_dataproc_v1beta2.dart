// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'namespaced_gke_deployment_target_dataproc_v1beta2.dart';

/// The GKE config for this cluster.
class const GkeClusterConfigDataprocV1beta2({
  /// Optional. A target for the deployment.
  final pulumi.Input<NamespacedGkeDeploymentTargetDataprocV1beta2?>?
  namespacedGkeDeploymentTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespacedGkeDeploymentTarget':
          ?pulumi.Input.mapOptionalInputValue<
            NamespacedGkeDeploymentTargetDataprocV1beta2,
            Map<String, dynamic>
          >(namespacedGkeDeploymentTarget, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespacedGkeDeploymentTarget: pulumi.decodeOptionalObjectInput(
        map['namespacedGkeDeploymentTarget'],
        NamespacedGkeDeploymentTargetDataprocV1beta2.fromMap,
      ),
    );
  }
}
