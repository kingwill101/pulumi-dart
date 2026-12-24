// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkcloud_get_kubernetes_cluster_feature_args_doc}
/// Arguments for getKubernetesClusterFeature.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_get_kubernetes_cluster_feature_args_doc}
class const GetKubernetesClusterFeatureArgs({
  /// The name of the feature.
  required final pulumi.Input<String> featureName,

  /// The name of the Kubernetes cluster.
  required final pulumi.Input<String> kubernetesClusterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureName': featureName,
      'kubernetesClusterName': kubernetesClusterName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureName: pulumi.decodeInput(map['featureName'], pulumi.decodeString),
      kubernetesClusterName: pulumi.decodeInput(
        map['kubernetesClusterName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
