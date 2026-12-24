// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A GKE Workload (Deployment, StatefulSet, etc). The field names correspond to the metadata labels on monitored resources that fall under a workload (for example, k8s_container or k8s_pod).
class const GkeWorkload({
  /// The name of the parent cluster.
  final pulumi.Input<String?>? clusterName,

  /// The location of the parent cluster. This may be a zone or region.
  final pulumi.Input<String?>? location,

  /// The name of the parent namespace.
  final pulumi.Input<String?>? namespaceName,

  /// The name of this workload.
  final pulumi.Input<String?>? topLevelControllerName,

  /// The type of this workload (for example, "Deployment" or "DaemonSet")
  final pulumi.Input<String?>? topLevelControllerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': ?clusterName,
      'location': ?location,
      'namespaceName': ?namespaceName,
      'topLevelControllerName': ?topLevelControllerName,
      'topLevelControllerType': ?topLevelControllerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      topLevelControllerName: pulumi.decodeOptionalInput(
        map['topLevelControllerName'],
        pulumi.decodeString,
      ),
      topLevelControllerType: pulumi.decodeOptionalInput(
        map['topLevelControllerType'],
        pulumi.decodeString,
      ),
    );
  }
}
