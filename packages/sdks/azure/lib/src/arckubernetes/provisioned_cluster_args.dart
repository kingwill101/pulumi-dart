// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'provisioned_cluster_azure_active_directory.dart';
import 'provisioned_cluster_identity.dart';

/// {@template pulumi_arckubernetes_provisioned_cluster_provisioned_cluster_args_doc}
/// The set of arguments for ProvisionedCluster.
/// {@endtemplate}
/// {@macro pulumi_arckubernetes_provisioned_cluster_provisioned_cluster_args_doc}
class const ProvisionedClusterArgs({
  /// Whether the Arc agents will be upgraded automatically to the latest version. Defaults to `true`.
  final pulumi.Input<bool?>? arcAgentAutoUpgradeEnabled,

  /// The version of the Arc agents to be installed on the cluster.
  final pulumi.Input<String?>? arcAgentDesiredVersion,

  /// An `azureActiveDirectory` block as defined below.
  final pulumi.Input<ProvisionedClusterAzureActiveDirectory?>?
  azureActiveDirectory,

  /// An `identity` block as defined below. Changing this forces a new Arc Kubernetes Provisioned Cluster to be created.
  required final pulumi.Input<ProvisionedClusterIdentity> identity,

  /// The Azure Region where the Arc Kubernetes Provisioned Cluster should exist. Changing this forces a new Arc Kubernetes Provisioned Cluster to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Arc Kubernetes Provisioned Cluster. Changing this forces a new Arc Kubernetes Provisioned Cluster to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Arc Kubernetes Provisioned Cluster should exist. Changing this forces a new Arc Kubernetes Provisioned Cluster to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags which should be assigned to the Arc Kubernetes Provisioned Cluster.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcAgentAutoUpgradeEnabled': ?arcAgentAutoUpgradeEnabled,
      'arcAgentDesiredVersion': ?arcAgentDesiredVersion,
      'azureActiveDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            ProvisionedClusterAzureActiveDirectory,
            Map<String, dynamic>
          >(azureActiveDirectory, (value) => value.toMap()),
      'identity':
          pulumi.Input.mapInputValue<
            ProvisionedClusterIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      identity: pulumi.decodeObjectInput(
        map['identity'],
        ProvisionedClusterIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
