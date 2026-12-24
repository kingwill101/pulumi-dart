// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'administrator_configuration_response.dart';
import 'agent_options_response.dart';
import 'agent_pool_upgrade_settings_response.dart';
import 'attached_network_configuration_response.dart';
import 'extended_location_response.dart';
import 'kubernetes_label_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAgentPool.
class const GetAgentPoolResult({
  /// The administrator credentials to be used for the nodes in this agent pool.
  final AdministratorConfigurationResponse? administratorConfiguration,

  /// The configurations that will be applied to each agent in this agent pool.
  final AgentOptionsResponse? agentOptions,

  /// The configuration of networks being attached to the agent pool for use by the workloads that run on this Kubernetes cluster.
  final AttachedNetworkConfigurationResponse? attachedNetworkConfiguration,

  /// The list of availability zones of the Network Cloud cluster used for the provisioning of nodes in this agent pool. If not specified, all availability zones will be used.
  final List<String>? availabilityZones,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The number of virtual machines that use this configuration.
  final double? count,

  /// The current status of the agent pool.
  final String? detailedStatus,

  /// The descriptive message about the current detailed status.
  final String? detailedStatusMessage,

  /// Resource ETag.
  final String? etag,

  /// The extended location of the cluster associated with the resource.
  final ExtendedLocationResponse? extendedLocation,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The Kubernetes version running in this agent pool.
  final String? kubernetesVersion,

  /// The labels applied to the nodes in this agent pool.
  final List<KubernetesLabelResponse>? labels,

  /// The geo-location where the resource lives
  final String? location,

  /// The selection of how this agent pool is utilized, either as a system pool or a user pool. System pools run the features and critical services for the Kubernetes Cluster, while user pools are dedicated to user workloads. Every Kubernetes cluster must contain at least one system node pool with at least one node.
  final String? mode,

  /// The name of the resource
  final String? name,

  /// The provisioning state of the agent pool.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The taints applied to the nodes in this agent pool.
  final List<KubernetesLabelResponse>? taints,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The configuration of the agent pool.
  final AgentPoolUpgradeSettingsResponse? upgradeSettings,

  /// The name of the VM SKU that determines the size of resources allocated for node VMs.
  final String? vmSkuName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorConfiguration': ?administratorConfiguration?.toMap(),
      'agentOptions': ?agentOptions?.toMap(),
      'attachedNetworkConfiguration': ?attachedNetworkConfiguration?.toMap(),
      'availabilityZones': ?availabilityZones,
      'azureApiVersion': ?azureApiVersion,
      'count': ?count,
      'detailedStatus': ?detailedStatus,
      'detailedStatusMessage': ?detailedStatusMessage,
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'kubernetesVersion': ?kubernetesVersion,
      'labels': ?switch (labels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            KubernetesLabelResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'mode': ?mode,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'taints': ?switch (taints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            KubernetesLabelResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
      'upgradeSettings': ?upgradeSettings?.toMap(),
      'vmSkuName': ?vmSkuName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorConfiguration: pulumi.decodeNullableObject(
        map['administratorConfiguration'],
        AdministratorConfigurationResponse.fromMap,
      ),
      agentOptions: pulumi.decodeNullableObject(
        map['agentOptions'],
        AgentOptionsResponse.fromMap,
      ),
      attachedNetworkConfiguration: pulumi.decodeNullableObject(
        map['attachedNetworkConfiguration'],
        AttachedNetworkConfigurationResponse.fromMap,
      ),
      availabilityZones: pulumi.decodeOptional(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      count: pulumi.decodeOptional(map['count'], pulumi.decodeNumber),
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kubernetesVersion: pulumi.decodeOptional(
        map['kubernetesVersion'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) =>
            pulumi.decodeObjectList(value, KubernetesLabelResponse.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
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
      taints: pulumi.decodeOptional(
        map['taints'],
        (value) =>
            pulumi.decodeObjectList(value, KubernetesLabelResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      upgradeSettings: pulumi.decodeNullableObject(
        map['upgradeSettings'],
        AgentPoolUpgradeSettingsResponse.fromMap,
      ),
      vmSkuName: pulumi.decodeOptional(map['vmSkuName'], pulumi.decodeString),
    );
  }
}
