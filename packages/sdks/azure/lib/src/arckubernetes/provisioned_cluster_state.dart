// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'provisioned_cluster_azure_active_directory.dart';
import 'provisioned_cluster_identity.dart';

/// Input properties used for looking up and filtering ProvisionedCluster resources.
class const ProvisionedClusterState({
  /// The version of the agent running on the cluster resource.
  final pulumi.Input<String?>? agentVersion,

  /// Whether the Arc agents will be upgraded automatically to the latest version. Defaults to `true`.
  final pulumi.Input<bool?>? arcAgentAutoUpgradeEnabled,

  /// The version of the Arc agents to be installed on the cluster.
  final pulumi.Input<String?>? arcAgentDesiredVersion,

  /// An `azureActiveDirectory` block as defined below.
  final pulumi.Input<ProvisionedClusterAzureActiveDirectory?>?
  azureActiveDirectory,

  /// The distribution running on this Arc Kubernetes Provisioned Cluster.
  final pulumi.Input<String?>? distribution,

  /// An `identity` block as defined below. Changing this forces a new Arc Kubernetes Provisioned Cluster to be created.
  final pulumi.Input<ProvisionedClusterIdentity?>? identity,

  /// The infrastructure on which the Arc Kubernetes Provisioned Cluster is running on.
  final pulumi.Input<String?>? infrastructure,

  /// The Kubernetes version of the cluster resource.
  final pulumi.Input<String?>? kubernetesVersion,

  /// The Azure Region where the Arc Kubernetes Provisioned Cluster should exist. Changing this forces a new Arc Kubernetes Provisioned Cluster to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Arc Kubernetes Provisioned Cluster. Changing this forces a new Arc Kubernetes Provisioned Cluster to be created.
  final pulumi.Input<String?>? name,

  /// The cluster offering.
  final pulumi.Input<String?>? offering,

  /// The name of the Resource Group where the Arc Kubernetes Provisioned Cluster should exist. Changing this forces a new Arc Kubernetes Provisioned Cluster to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags which should be assigned to the Arc Kubernetes Provisioned Cluster.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The number of CPU cores present in the cluster resource.
  final pulumi.Input<int?>? totalCoreCount,

  /// The number of nodes present in the cluster resource.
  final pulumi.Input<int?>? totalNodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentVersion': ?agentVersion,
      'arcAgentAutoUpgradeEnabled': ?arcAgentAutoUpgradeEnabled,
      'arcAgentDesiredVersion': ?arcAgentDesiredVersion,
      'azureActiveDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            ProvisionedClusterAzureActiveDirectory,
            Map<String, dynamic>
          >(azureActiveDirectory, (value) => value.toMap()),
      'distribution': ?distribution,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ProvisionedClusterIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'infrastructure': ?infrastructure,
      'kubernetesVersion': ?kubernetesVersion,
      'location': ?location,
      'name': ?name,
      'offering': ?offering,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'totalCoreCount': ?totalCoreCount,
      'totalNodeCount': ?totalNodeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentVersion: pulumi.decodeOptionalInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      arcAgentAutoUpgradeEnabled: pulumi.decodeOptionalInput(
        map['arcAgentAutoUpgradeEnabled'],
        pulumi.decodeBool,
      ),
      arcAgentDesiredVersion: pulumi.decodeOptionalInput(
        map['arcAgentDesiredVersion'],
        pulumi.decodeString,
      ),
      azureActiveDirectory: pulumi.decodeOptionalObjectInput(
        map['azureActiveDirectory'],
        ProvisionedClusterAzureActiveDirectory.fromMap,
      ),
      distribution: pulumi.decodeOptionalInput(
        map['distribution'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ProvisionedClusterIdentity.fromMap,
      ),
      infrastructure: pulumi.decodeOptionalInput(
        map['infrastructure'],
        pulumi.decodeString,
      ),
      kubernetesVersion: pulumi.decodeOptionalInput(
        map['kubernetesVersion'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      offering: pulumi.decodeOptionalInput(
        map['offering'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      totalCoreCount: pulumi.decodeOptionalInput(
        map['totalCoreCount'],
        pulumi.decodeInt,
      ),
      totalNodeCount: pulumi.decodeOptionalInput(
        map['totalNodeCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
