// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aad_configuration_response.dart';
import 'administrator_configuration_response.dart';
import 'available_upgrade_response.dart';
import 'control_plane_node_configuration_response.dart';
import 'extended_location_response.dart';
import 'feature_status_response.dart';
import 'initial_agent_pool_configuration_response.dart';
import 'kubernetes_cluster_node_response.dart';
import 'managed_resource_group_configuration_response.dart';
import 'network_configuration_response.dart';
import 'system_data_response.dart';

/// Result data returned by getKubernetesCluster.
class const GetKubernetesClusterResult({
  /// The Azure Active Directory Integration properties.
  final AadConfigurationResponse? aadConfiguration,

  /// The administrative credentials that will be applied to the control plane and agent pool nodes that do not specify their own values.
  final AdministratorConfigurationResponse? administratorConfiguration,

  /// The full list of network resource IDs that are attached to this cluster, including those attached only to specific agent pools.
  final List<String>? attachedNetworkIds,

  /// The list of versions that this Kubernetes cluster can be upgraded to.
  final List<AvailableUpgradeResponse>? availableUpgrades,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource ID of the Network Cloud cluster.
  final String? clusterId,

  /// The resource ID of the connected cluster set up when this Kubernetes cluster is created.
  final String? connectedClusterId,

  /// The current running version of Kubernetes on the control plane.
  final String? controlPlaneKubernetesVersion,

  /// The defining characteristics of the control plane for this Kubernetes Cluster.
  final ControlPlaneNodeConfigurationResponse? controlPlaneNodeConfiguration,

  /// The current status of the Kubernetes cluster.
  final String? detailedStatus,

  /// The descriptive message about the current detailed status.
  final String? detailedStatusMessage,

  /// Resource ETag.
  final String? etag,

  /// The extended location of the cluster associated with the resource.
  final ExtendedLocationResponse? extendedLocation,

  /// The current feature settings.
  final List<FeatureStatusResponse>? featureStatuses,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The agent pools that are created with this Kubernetes cluster for running critical system services and workloads. This data in this field is only used during creation, and the field will be empty following the creation of the Kubernetes Cluster. After creation, the management of agent pools is done using the agentPools sub-resource.
  final List<InitialAgentPoolConfigurationResponse>?
  initialAgentPoolConfigurations,

  /// The Kubernetes version for this cluster.
  final String? kubernetesVersion,

  /// The geo-location where the resource lives
  final String? location,

  /// The configuration of the managed resource group associated with the resource.
  final ManagedResourceGroupConfigurationResponse?
  managedResourceGroupConfiguration,

  /// The name of the resource
  final String? name,

  /// The configuration of the Kubernetes cluster networking, including the attachment of networks that span the cluster.
  final NetworkConfigurationResponse? networkConfiguration,

  /// The details of the nodes in this cluster.
  final List<KubernetesClusterNodeResponse>? nodes,

  /// The provisioning state of the Kubernetes cluster resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadConfiguration': ?aadConfiguration?.toMap(),
      'administratorConfiguration': ?administratorConfiguration?.toMap(),
      'attachedNetworkIds': ?attachedNetworkIds,
      'availableUpgrades': ?switch (availableUpgrades) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AvailableUpgradeResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'clusterId': ?clusterId,
      'connectedClusterId': ?connectedClusterId,
      'controlPlaneKubernetesVersion': ?controlPlaneKubernetesVersion,
      'controlPlaneNodeConfiguration': ?controlPlaneNodeConfiguration?.toMap(),
      'detailedStatus': ?detailedStatus,
      'detailedStatusMessage': ?detailedStatusMessage,
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'featureStatuses': ?switch (featureStatuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<FeatureStatusResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'initialAgentPoolConfigurations':
          ?switch (initialAgentPoolConfigurations) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                InitialAgentPoolConfigurationResponse,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'kubernetesVersion': ?kubernetesVersion,
      'location': ?location,
      'managedResourceGroupConfiguration': ?managedResourceGroupConfiguration
          ?.toMap(),
      'name': ?name,
      'networkConfiguration': ?networkConfiguration?.toMap(),
      'nodes': ?switch (nodes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            KubernetesClusterNodeResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadConfiguration: pulumi.decodeNullableObject(
        map['aadConfiguration'],
        AadConfigurationResponse.fromMap,
      ),
      administratorConfiguration: pulumi.decodeNullableObject(
        map['administratorConfiguration'],
        AdministratorConfigurationResponse.fromMap,
      ),
      attachedNetworkIds: pulumi.decodeOptional(
        map['attachedNetworkIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      availableUpgrades: pulumi.decodeOptional(
        map['availableUpgrades'],
        (value) =>
            pulumi.decodeObjectList(value, AvailableUpgradeResponse.fromMap),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      connectedClusterId: pulumi.decodeOptional(
        map['connectedClusterId'],
        pulumi.decodeString,
      ),
      controlPlaneKubernetesVersion: pulumi.decodeOptional(
        map['controlPlaneKubernetesVersion'],
        pulumi.decodeString,
      ),
      controlPlaneNodeConfiguration: pulumi.decodeNullableObject(
        map['controlPlaneNodeConfiguration'],
        ControlPlaneNodeConfigurationResponse.fromMap,
      ),
      detailedStatus: pulumi.decodeOptional(
        map['detailedStatus'],
        pulumi.decodeString,
      ),
      detailedStatusMessage: pulumi.decodeOptional(
        map['detailedStatusMessage'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      featureStatuses: pulumi.decodeOptional(
        map['featureStatuses'],
        (value) =>
            pulumi.decodeObjectList(value, FeatureStatusResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      initialAgentPoolConfigurations: pulumi.decodeOptional(
        map['initialAgentPoolConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          InitialAgentPoolConfigurationResponse.fromMap,
        ),
      ),
      kubernetesVersion: pulumi.decodeOptional(
        map['kubernetesVersion'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedResourceGroupConfiguration: pulumi.decodeNullableObject(
        map['managedResourceGroupConfiguration'],
        ManagedResourceGroupConfigurationResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConfiguration: pulumi.decodeNullableObject(
        map['networkConfiguration'],
        NetworkConfigurationResponse.fromMap,
      ),
      nodes: pulumi.decodeOptional(
        map['nodes'],
        (value) => pulumi.decodeObjectList(
          value,
          KubernetesClusterNodeResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
