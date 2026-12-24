// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'administrator_configuration.dart';
import 'agent_options.dart';
import 'agent_pool_upgrade_settings.dart';
import 'attached_network_configuration.dart';
import 'extended_location.dart';
import 'kubernetes_label.dart';

/// {@template pulumi_networkcloud_agent_pool_args_doc}
/// The set of arguments for AgentPool.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_agent_pool_args_doc}
class const AgentPoolArgs({
  /// The administrator credentials to be used for the nodes in this agent pool.
  final pulumi.Input<AdministratorConfiguration?>? administratorConfiguration,

  /// The configurations that will be applied to each agent in this agent pool.
  final pulumi.Input<AgentOptions?>? agentOptions,

  /// The name of the Kubernetes cluster agent pool.
  final pulumi.Input<String?>? agentPoolName,

  /// The configuration of networks being attached to the agent pool for use by the workloads that run on this Kubernetes cluster.
  final pulumi.Input<AttachedNetworkConfiguration?>?
  attachedNetworkConfiguration,

  /// The list of availability zones of the Network Cloud cluster used for the provisioning of nodes in this agent pool. If not specified, all availability zones will be used.
  final pulumi.Input<List<String>?>? availabilityZones,

  /// The number of virtual machines that use this configuration.
  required final pulumi.Input<double> count,

  /// The extended location of the cluster associated with the resource.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// The name of the Kubernetes cluster.
  required final pulumi.Input<String> kubernetesClusterName,

  /// The labels applied to the nodes in this agent pool.
  final pulumi.Input<List<KubernetesLabel>?>? labels,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The selection of how this agent pool is utilized, either as a system pool or a user pool. System pools run the features and critical services for the Kubernetes Cluster, while user pools are dedicated to user workloads. Every Kubernetes cluster must contain at least one system node pool with at least one node.
  required final pulumi.Input<dynamic> mode,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The taints applied to the nodes in this agent pool.
  final pulumi.Input<List<KubernetesLabel>?>? taints,

  /// The configuration of the agent pool.
  final pulumi.Input<AgentPoolUpgradeSettings?>? upgradeSettings,

  /// The name of the VM SKU that determines the size of resources allocated for node VMs.
  required final pulumi.Input<String> vmSkuName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AdministratorConfiguration,
            Map<String, dynamic>
          >(administratorConfiguration, (value) => value.toMap()),
      'agentOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AgentOptions,
            Map<String, dynamic>
          >(agentOptions, (value) => value.toMap()),
      'agentPoolName': ?agentPoolName,
      'attachedNetworkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AttachedNetworkConfiguration,
            Map<String, dynamic>
          >(attachedNetworkConfiguration, (value) => value.toMap()),
      'availabilityZones': ?availabilityZones,
      'count': count,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'kubernetesClusterName': kubernetesClusterName,
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<KubernetesLabel>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<KubernetesLabel, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'mode': mode,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'taints':
          ?pulumi.Input.mapOptionalInputValue<
            List<KubernetesLabel>,
            List<Map<String, dynamic>>
          >(
            taints,
            (value) =>
                pulumi.Input.encodeList<KubernetesLabel, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'upgradeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPoolUpgradeSettings,
            Map<String, dynamic>
          >(upgradeSettings, (value) => value.toMap()),
      'vmSkuName': vmSkuName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorConfiguration: pulumi.decodeOptionalObjectInput(
        map['administratorConfiguration'],
        AdministratorConfiguration.fromMap,
      ),
      agentOptions: pulumi.decodeOptionalObjectInput(
        map['agentOptions'],
        AgentOptions.fromMap,
      ),
      agentPoolName: pulumi.decodeOptionalInput(
        map['agentPoolName'],
        pulumi.decodeString,
      ),
      attachedNetworkConfiguration: pulumi.decodeOptionalObjectInput(
        map['attachedNetworkConfiguration'],
        AttachedNetworkConfiguration.fromMap,
      ),
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      count: pulumi.decodeInput(map['count'], pulumi.decodeNumber),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      kubernetesClusterName: pulumi.decodeInput(
        map['kubernetesClusterName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeObjectList(value, KubernetesLabel.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeInput(map['mode'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      taints: pulumi.decodeOptionalInput(
        map['taints'],
        (value) => pulumi.decodeObjectList(value, KubernetesLabel.fromMap),
      ),
      upgradeSettings: pulumi.decodeOptionalObjectInput(
        map['upgradeSettings'],
        AgentPoolUpgradeSettings.fromMap,
      ),
      vmSkuName: pulumi.decodeInput(map['vmSkuName'], pulumi.decodeString),
    );
  }
}
