// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aad_configuration.dart';
import 'administrator_configuration.dart';
import 'control_plane_node_configuration.dart';
import 'extended_location.dart';
import 'initial_agent_pool_configuration.dart';
import 'managed_resource_group_configuration.dart';
import 'network_configuration.dart';

/// {@template pulumi_networkcloud_kubernetes_cluster_args_doc}
/// The set of arguments for KubernetesCluster.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_kubernetes_cluster_args_doc}
class const KubernetesClusterArgs({
  /// The Azure Active Directory Integration properties.
  final pulumi.Input<AadConfiguration?>? aadConfiguration,

  /// The administrative credentials that will be applied to the control plane and agent pool nodes that do not specify their own values.
  final pulumi.Input<AdministratorConfiguration?>? administratorConfiguration,

  /// The defining characteristics of the control plane for this Kubernetes Cluster.
  required final pulumi.Input<ControlPlaneNodeConfiguration>
  controlPlaneNodeConfiguration,

  /// The extended location of the cluster associated with the resource.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// The agent pools that are created with this Kubernetes cluster for running critical system services and workloads. This data in this field is only used during creation, and the field will be empty following the creation of the Kubernetes Cluster. After creation, the management of agent pools is done using the agentPools sub-resource.
  required final pulumi.Input<List<InitialAgentPoolConfiguration>>
  initialAgentPoolConfigurations,

  /// The name of the Kubernetes cluster.
  final pulumi.Input<String?>? kubernetesClusterName,

  /// The Kubernetes version for this cluster.
  required final pulumi.Input<String> kubernetesVersion,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The configuration of the managed resource group associated with the resource.
  final pulumi.Input<ManagedResourceGroupConfiguration?>?
  managedResourceGroupConfiguration,

  /// The configuration of the Kubernetes cluster networking, including the attachment of networks that span the cluster.
  required final pulumi.Input<NetworkConfiguration> networkConfiguration,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AadConfiguration,
            Map<String, dynamic>
          >(aadConfiguration, (value) => value.toMap()),
      'administratorConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AdministratorConfiguration,
            Map<String, dynamic>
          >(administratorConfiguration, (value) => value.toMap()),
      'controlPlaneNodeConfiguration':
          pulumi.Input.mapInputValue<
            ControlPlaneNodeConfiguration,
            Map<String, dynamic>
          >(controlPlaneNodeConfiguration, (value) => value.toMap()),
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'initialAgentPoolConfigurations':
          pulumi.Input.mapInputValue<
            List<InitialAgentPoolConfiguration>,
            List<Map<String, dynamic>>
          >(
            initialAgentPoolConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  InitialAgentPoolConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kubernetesClusterName': ?kubernetesClusterName,
      'kubernetesVersion': kubernetesVersion,
      'location': ?location,
      'managedResourceGroupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedResourceGroupConfiguration,
            Map<String, dynamic>
          >(managedResourceGroupConfiguration, (value) => value.toMap()),
      'networkConfiguration':
          pulumi.Input.mapInputValue<
            NetworkConfiguration,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadConfiguration: pulumi.decodeOptionalObjectInput(
        map['aadConfiguration'],
        AadConfiguration.fromMap,
      ),
      administratorConfiguration: pulumi.decodeOptionalObjectInput(
        map['administratorConfiguration'],
        AdministratorConfiguration.fromMap,
      ),
      controlPlaneNodeConfiguration: pulumi.decodeObjectInput(
        map['controlPlaneNodeConfiguration'],
        ControlPlaneNodeConfiguration.fromMap,
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      initialAgentPoolConfigurations: pulumi.decodeInput(
        map['initialAgentPoolConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          InitialAgentPoolConfiguration.fromMap,
        ),
      ),
      kubernetesClusterName: pulumi.decodeOptionalInput(
        map['kubernetesClusterName'],
        pulumi.decodeString,
      ),
      kubernetesVersion: pulumi.decodeInput(
        map['kubernetesVersion'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedResourceGroupConfiguration: pulumi.decodeOptionalObjectInput(
        map['managedResourceGroupConfiguration'],
        ManagedResourceGroupConfiguration.fromMap,
      ),
      networkConfiguration: pulumi.decodeObjectInput(
        map['networkConfiguration'],
        NetworkConfiguration.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
