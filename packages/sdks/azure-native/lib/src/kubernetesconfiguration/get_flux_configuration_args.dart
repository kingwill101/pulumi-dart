// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kubernetesconfiguration_get_flux_configuration_args_doc}
/// Arguments for getFluxConfiguration.
/// {@endtemplate}
/// {@macro pulumi_kubernetesconfiguration_get_flux_configuration_args_doc}
class const GetFluxConfigurationArgs({
  /// The name of the kubernetes cluster.
  required final pulumi.Input<String> clusterName,

  /// The Kubernetes cluster resource name - i.e. managedClusters, connectedClusters, provisionedClusters.
  required final pulumi.Input<String> clusterResourceName,

  /// The Kubernetes cluster RP - i.e. Microsoft.ContainerService, Microsoft.Kubernetes, Microsoft.HybridContainerService.
  required final pulumi.Input<String> clusterRp,

  /// Name of the Flux Configuration.
  required final pulumi.Input<String> fluxConfigurationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'clusterResourceName': clusterResourceName,
      'clusterRp': clusterRp,
      'fluxConfigurationName': fluxConfigurationName,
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
      fluxConfigurationName: pulumi.decodeInput(
        map['fluxConfigurationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
