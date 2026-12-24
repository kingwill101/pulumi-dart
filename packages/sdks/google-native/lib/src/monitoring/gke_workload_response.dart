// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A GKE Workload (Deployment, StatefulSet, etc). The field names correspond to the metadata labels on monitored resources that fall under a workload (for example, k8s_container or k8s_pod).
class const GkeWorkloadResponse({
  /// The name of the parent cluster.
  required final pulumi.Input<String> clusterName,

  /// The location of the parent cluster. This may be a zone or region.
  required final pulumi.Input<String> location,

  /// The name of the parent namespace.
  required final pulumi.Input<String> namespaceName,

  /// The project this resource lives in. For legacy services migrated from the Custom type, this may be a distinct project from the one parenting the service itself.
  required final pulumi.Input<String> project,

  /// The name of this workload.
  required final pulumi.Input<String> topLevelControllerName,

  /// The type of this workload (for example, "Deployment" or "DaemonSet")
  required final pulumi.Input<String> topLevelControllerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'location': location,
      'namespaceName': namespaceName,
      'project': project,
      'topLevelControllerName': topLevelControllerName,
      'topLevelControllerType': topLevelControllerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      topLevelControllerName: pulumi.decodeInput(
        map['topLevelControllerName'],
        pulumi.decodeString,
      ),
      topLevelControllerType: pulumi.decodeInput(
        map['topLevelControllerType'],
        pulumi.decodeString,
      ),
    );
  }
}
