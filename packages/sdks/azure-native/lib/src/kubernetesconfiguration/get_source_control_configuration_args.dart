// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kubernetesconfiguration_get_source_control_configuration_args_doc}
/// Arguments for getSourceControlConfiguration.
/// {@endtemplate}
/// {@macro pulumi_kubernetesconfiguration_get_source_control_configuration_args_doc}
class const GetSourceControlConfigurationArgs({
  /// The name of the kubernetes cluster.
  required final pulumi.Input<String> clusterName,

  /// The Kubernetes cluster resource name - i.e. managedClusters, connectedClusters, provisionedClusters.
  required final pulumi.Input<String> clusterResourceName,

  /// The Kubernetes cluster RP - i.e. Microsoft.ContainerService, Microsoft.Kubernetes, Microsoft.HybridContainerService.
  required final pulumi.Input<String> clusterRp,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the Source Control Configuration.
  required final pulumi.Input<String> sourceControlConfigurationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'clusterResourceName': clusterResourceName,
      'clusterRp': clusterRp,
      'resourceGroupName': resourceGroupName,
      'sourceControlConfigurationName': sourceControlConfigurationName,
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceControlConfigurationName: pulumi.decodeInput(
        map['sourceControlConfigurationName'],
        pulumi.decodeString,
      ),
    );
  }
}
