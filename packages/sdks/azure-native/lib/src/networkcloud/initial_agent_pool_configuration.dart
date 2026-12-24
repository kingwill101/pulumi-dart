// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'administrator_configuration.dart';
import 'agent_options.dart';
import 'agent_pool_upgrade_settings.dart';
import 'attached_network_configuration.dart';
import 'kubernetes_label.dart';

class const InitialAgentPoolConfiguration({
  /// The administrator credentials to be used for the nodes in this agent pool.
  final pulumi.Input<AdministratorConfiguration?>? administratorConfiguration,

  /// The configurations that will be applied to each agent in this agent pool.
  final pulumi.Input<AgentOptions?>? agentOptions,

  /// The configuration of networks being attached to the agent pool for use by the workloads that run on this Kubernetes cluster.
  final pulumi.Input<AttachedNetworkConfiguration?>?
  attachedNetworkConfiguration,

  /// The list of availability zones of the Network Cloud cluster used for the provisioning of nodes in this agent pool. If not specified, all availability zones will be used.
  final pulumi.Input<List<String>?>? availabilityZones,

  /// The number of virtual machines that use this configuration.
  required final pulumi.Input<double> count,

  /// The labels applied to the nodes in this agent pool.
  final pulumi.Input<List<KubernetesLabel>?>? labels,

  /// The selection of how this agent pool is utilized, either as a system pool or a user pool. System pools run the features and critical services for the Kubernetes Cluster, while user pools are dedicated to user workloads. Every Kubernetes cluster must contain at least one system node pool with at least one node.
  required final pulumi.Input<dynamic> mode,

  /// The name that will be used for the agent pool resource representing this agent pool.
  required final pulumi.Input<String> name,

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
      'attachedNetworkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AttachedNetworkConfiguration,
            Map<String, dynamic>
          >(attachedNetworkConfiguration, (value) => value.toMap()),
      'availabilityZones': ?availabilityZones,
      'count': count,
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
      'mode': mode,
      'name': name,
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
      attachedNetworkConfiguration: pulumi.decodeOptionalObjectInput(
        map['attachedNetworkConfiguration'],
        AttachedNetworkConfiguration.fromMap,
      ),
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      count: pulumi.decodeInput(map['count'], pulumi.decodeNumber),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeObjectList(value, KubernetesLabel.fromMap),
      ),
      mode: pulumi.decodeInput(map['mode'], (value) => value),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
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
