// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kubernetesconfiguration_get_extension_args_doc}
/// Arguments for getExtension.
/// {@endtemplate}
/// {@macro pulumi_kubernetesconfiguration_get_extension_args_doc}
class const GetExtensionArgs({
  /// The name of the kubernetes cluster.
  required final pulumi.Input<String> clusterName,

  /// The Kubernetes cluster resource name - i.e. managedClusters, connectedClusters, provisionedClusters.
  required final pulumi.Input<String> clusterResourceName,

  /// The Kubernetes cluster RP - i.e. Microsoft.ContainerService, Microsoft.Kubernetes, Microsoft.HybridContainerService.
  required final pulumi.Input<String> clusterRp,

  /// Name of the Extension.
  required final pulumi.Input<String> extensionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'clusterResourceName': clusterResourceName,
      'clusterRp': clusterRp,
      'extensionName': extensionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      clusterResourceName: pulumi.decodeInput(
        map['clusterResourceName'],
        pulumi.decodeString,
      ),
      clusterRp: pulumi.decodeInput(map['clusterRp'], pulumi.decodeString),
      extensionName: pulumi.decodeInput(
        map['extensionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
