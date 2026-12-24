// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automatic_cluster_api_server_access.dart';
import 'automatic_cluster_hosted_system.dart';
import 'automatic_cluster_identity.dart';
import 'automatic_cluster_kube_config.dart';
import 'automatic_cluster_private_cluster.dart';
import 'automatic_cluster_service_mesh.dart';
import 'automatic_cluster_web_app_routing_ingress.dart';

/// Input properties used for looking up and filtering AutomaticCluster resources.
class const AutomaticClusterState({
  /// An `apiServerAccess` block as defined below.
  final pulumi.Input<AutomaticClusterApiServerAccess?>? apiServerAccess,

  /// The current version running on the Azure Kubernetes Managed Cluster.
  final pulumi.Input<String?>? currentKubernetesVersion,

  /// The FQDN of the Azure Kubernetes Managed Cluster.
  final pulumi.Input<String?>? fullyQualifiedDomainName,

  /// A `hostedSystem` block as defined below.
  final pulumi.Input<AutomaticClusterHostedSystem?>? hostedSystem,

  /// An `identity` block as defined below.
  final pulumi.Input<AutomaticClusterIdentity?>? identity,

  /// Raw Kubernetes config to be used by [kubectl](https://kubernetes.io/docs/reference/kubectl/overview/) and other compatible tools.
  final pulumi.Input<String?>? kubeConfigRaw,

  /// A `kubeConfig` block as defined below.
  final pulumi.Input<List<AutomaticClusterKubeConfig>?>? kubeConfigs,

  /// The location where the Managed Kubernetes Cluster should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Managed Kubernetes Cluster to create. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Resource Group containing the resources for this Managed Kubernetes Cluster.
  final pulumi.Input<String?>? nodeResourceGroupId,

  /// The OIDC issuer URL that is associated with the cluster.
  final pulumi.Input<String?>? oidcIssuerUrl,

  /// The FQDN for the Azure Portal resources when private link has been enabled, which is only resolvable inside the Virtual Network used by the Kubernetes Cluster.
  final pulumi.Input<String?>? portalFullyQualifiedDomainName,

  /// A `privateCluster` block as defined below.
  final pulumi.Input<AutomaticClusterPrivateCluster?>? privateCluster,

  /// The FQDN for the Kubernetes Cluster when private link has been enabled, which is only resolvable inside the Virtual Network used by the Kubernetes Cluster.
  final pulumi.Input<String?>? privateFullyQualifiedDomainName,

  /// Specifies the Resource Group where the Managed Kubernetes Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `serviceMesh` block as defined below.
  final pulumi.Input<AutomaticClusterServiceMesh?>? serviceMesh,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `webAppRoutingIngress` block as defined below.
  final pulumi.Input<AutomaticClusterWebAppRoutingIngress?>?
  webAppRoutingIngress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiServerAccess':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticClusterApiServerAccess,
            Map<String, dynamic>
          >(apiServerAccess, (value) => value.toMap()),
      'currentKubernetesVersion': ?currentKubernetesVersion,
      'fullyQualifiedDomainName': ?fullyQualifiedDomainName,
      'hostedSystem':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticClusterHostedSystem,
            Map<String, dynamic>
          >(hostedSystem, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticClusterIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kubeConfigRaw': ?kubeConfigRaw,
      'kubeConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomaticClusterKubeConfig>,
            List<Map<String, dynamic>>
          >(
            kubeConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AutomaticClusterKubeConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': ?name,
      'nodeResourceGroupId': ?nodeResourceGroupId,
      'oidcIssuerUrl': ?oidcIssuerUrl,
      'portalFullyQualifiedDomainName': ?portalFullyQualifiedDomainName,
      'privateCluster':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticClusterPrivateCluster,
            Map<String, dynamic>
          >(privateCluster, (value) => value.toMap()),
      'privateFullyQualifiedDomainName': ?privateFullyQualifiedDomainName,
      'resourceGroupName': ?resourceGroupName,
      'serviceMesh':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticClusterServiceMesh,
            Map<String, dynamic>
          >(serviceMesh, (value) => value.toMap()),
      'tags': ?tags,
      'webAppRoutingIngress':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticClusterWebAppRoutingIngress,
            Map<String, dynamic>
          >(webAppRoutingIngress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiServerAccess: pulumi.decodeOptionalObjectInput(
        map['apiServerAccess'],
        AutomaticClusterApiServerAccess.fromMap,
      ),
      currentKubernetesVersion: pulumi.decodeOptionalInput(
        map['currentKubernetesVersion'],
        pulumi.decodeString,
      ),
      fullyQualifiedDomainName: pulumi.decodeOptionalInput(
        map['fullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      hostedSystem: pulumi.decodeOptionalObjectInput(
        map['hostedSystem'],
        AutomaticClusterHostedSystem.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AutomaticClusterIdentity.fromMap,
      ),
      kubeConfigRaw: pulumi.decodeOptionalInput(
        map['kubeConfigRaw'],
        pulumi.decodeString,
      ),
      kubeConfigs: pulumi.decodeOptionalInput(
        map['kubeConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, AutomaticClusterKubeConfig.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeResourceGroupId: pulumi.decodeOptionalInput(
        map['nodeResourceGroupId'],
        pulumi.decodeString,
      ),
      oidcIssuerUrl: pulumi.decodeOptionalInput(
        map['oidcIssuerUrl'],
        pulumi.decodeString,
      ),
      portalFullyQualifiedDomainName: pulumi.decodeOptionalInput(
        map['portalFullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      privateCluster: pulumi.decodeOptionalObjectInput(
        map['privateCluster'],
        AutomaticClusterPrivateCluster.fromMap,
      ),
      privateFullyQualifiedDomainName: pulumi.decodeOptionalInput(
        map['privateFullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceMesh: pulumi.decodeOptionalObjectInput(
        map['serviceMesh'],
        AutomaticClusterServiceMesh.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      webAppRoutingIngress: pulumi.decodeOptionalObjectInput(
        map['webAppRoutingIngress'],
        AutomaticClusterWebAppRoutingIngress.fromMap,
      ),
    );
  }
}
