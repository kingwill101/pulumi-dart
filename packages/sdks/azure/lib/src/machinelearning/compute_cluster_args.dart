// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_cluster_identity.dart';
import 'compute_cluster_scale_settings.dart';
import 'compute_cluster_ssh.dart';

/// {@template pulumi_machinelearning_compute_cluster_compute_cluster_args_doc}
/// The set of arguments for ComputeCluster.
/// {@endtemplate}
/// {@macro pulumi_machinelearning_compute_cluster_compute_cluster_args_doc}
class const ComputeClusterArgs({
  /// The description of the Machine Learning compute. Changing this forces a new Machine Learning Compute Cluster to be created.
  final pulumi.Input<String?>? description,

  /// An `identity` block as defined below.
  final pulumi.Input<ComputeClusterIdentity?>? identity,

  /// Whether local authentication methods is enabled. Defaults to `true`. Changing this forces a new Machine Learning Compute Cluster to be created.
  final pulumi.Input<bool?>? localAuthEnabled,

  /// The Azure Region where the Machine Learning Compute Cluster should exist. Changing this forces a new Machine Learning Compute Cluster to be created.
  final pulumi.Input<String?>? location,

  /// The ID of the Machine Learning Workspace. Changing this forces a new Machine Learning Compute Cluster to be created.
  required final pulumi.Input<String> machineLearningWorkspaceId,

  /// The name which should be used for this Machine Learning Compute Cluster. Changing this forces a new Machine Learning Compute Cluster to be created.
  final pulumi.Input<String?>? name,

  /// Whether the compute cluster will have a public ip. Defaults to `true`. Changing this forces a new Machine Learning Compute Cluster to be created.
  final pulumi.Input<bool?>? nodePublicIpEnabled,

  /// A `scaleSettings` block as defined below.
  required final pulumi.Input<ComputeClusterScaleSettings> scaleSettings,

  /// Credentials for an administrator user account that will be created on each compute node. A `ssh` block as defined below. Changing this forces a new Machine Learning Compute Cluster to be created.
  final pulumi.Input<ComputeClusterSsh?>? ssh,

  /// A boolean value indicating whether enable the public SSH port. Defaults to `false`. Changing this forces a new Machine Learning Compute Cluster to be created.
  final pulumi.Input<bool?>? sshPublicAccessEnabled,

  /// The ID of the Subnet that the Compute Cluster should reside in. Changing this forces a new Machine Learning Compute Cluster to be created.
  final pulumi.Input<String?>? subnetResourceId,

  /// A mapping of tags which should be assigned to the Machine Learning Compute Cluster.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The priority of the VM. Changing this forces a new Machine Learning Compute Cluster to be created. Accepted values are `Dedicated` and `LowPriority`.
  required final pulumi.Input<String> vmPriority,

  /// The size of the VM. Changing this forces a new Machine Learning Compute Cluster to be created.
  required final pulumi.Input<String> vmSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeClusterIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'localAuthEnabled': ?localAuthEnabled,
      'location': ?location,
      'machineLearningWorkspaceId': machineLearningWorkspaceId,
      'name': ?name,
      'nodePublicIpEnabled': ?nodePublicIpEnabled,
      'scaleSettings':
          pulumi.Input.mapInputValue<
            ComputeClusterScaleSettings,
            Map<String, dynamic>
          >(scaleSettings, (value) => value.toMap()),
      'ssh':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeClusterSsh,
            Map<String, dynamic>
          >(ssh, (value) => value.toMap()),
      'sshPublicAccessEnabled': ?sshPublicAccessEnabled,
      'subnetResourceId': ?subnetResourceId,
      'tags': ?tags,
      'vmPriority': vmPriority,
      'vmSize': vmSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ComputeClusterIdentity.fromMap,
      ),
      localAuthEnabled: pulumi.decodeOptionalInput(
        map['localAuthEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      machineLearningWorkspaceId: pulumi.decodeInput(
        map['machineLearningWorkspaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodePublicIpEnabled: pulumi.decodeOptionalInput(
        map['nodePublicIpEnabled'],
        pulumi.decodeBool,
      ),
      scaleSettings: pulumi.decodeObjectInput(
        map['scaleSettings'],
        ComputeClusterScaleSettings.fromMap,
      ),
      ssh: pulumi.decodeOptionalObjectInput(
        map['ssh'],
        ComputeClusterSsh.fromMap,
      ),
      sshPublicAccessEnabled: pulumi.decodeOptionalInput(
        map['sshPublicAccessEnabled'],
        pulumi.decodeBool,
      ),
      subnetResourceId: pulumi.decodeOptionalInput(
        map['subnetResourceId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vmPriority: pulumi.decodeInput(map['vmPriority'], pulumi.decodeString),
      vmSize: pulumi.decodeInput(map['vmSize'], pulumi.decodeString),
    );
  }
}
