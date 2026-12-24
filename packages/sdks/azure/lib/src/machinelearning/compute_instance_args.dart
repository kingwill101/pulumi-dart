// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_instance_assign_to_user.dart';
import 'compute_instance_identity.dart';
import 'compute_instance_ssh.dart';

/// {@template pulumi_machinelearning_compute_instance_compute_instance_args_doc}
/// The set of arguments for ComputeInstance.
/// {@endtemplate}
/// {@macro pulumi_machinelearning_compute_instance_compute_instance_args_doc}
class const ComputeInstanceArgs({
  /// A `assignToUser` block as defined below. A user explicitly assigned to a personal compute instance. Changing this forces a new Machine Learning Compute Instance to be created.
  final pulumi.Input<ComputeInstanceAssignToUser?>? assignToUser,

  /// The Compute Instance Authorization type. Possible values include: `personal`. Changing this forces a new Machine Learning Compute Instance to be created.
  final pulumi.Input<String?>? authorizationType,

  /// The description of the Machine Learning Compute Instance. Changing this forces a new Machine Learning Compute Instance to be created.
  final pulumi.Input<String?>? description,

  /// An `identity` block as defined below. Changing this forces a new Machine Learning Compute Instance to be created.
  final pulumi.Input<ComputeInstanceIdentity?>? identity,

  /// Whether local authentication methods is enabled. Defaults to `true`. Changing this forces a new Machine Learning Compute Instance to be created.
  final pulumi.Input<bool?>? localAuthEnabled,

  /// The ID of the Machine Learning Workspace. Changing this forces a new Machine Learning Compute Instance to be created.
  required final pulumi.Input<String> machineLearningWorkspaceId,

  /// The name which should be used for this Machine Learning Compute Instance. Changing this forces a new Machine Learning Compute Instance to be created.
  final pulumi.Input<String?>? name,

  /// Whether the compute instance will have a public ip. Defaults to `true`. Changing this forces a new Machine Learning Compute Cluster to be created.
  ///
  /// &gt; **Note:** The property `subnetResourceId` becomes required if `nodePublicIpEnabled` is set to `false`, and the instance's workspace is not using a managed network (i.e. the workspace's outbound isolation mode is `Disabled`).
  final pulumi.Input<bool?>? nodePublicIpEnabled,

  /// A `ssh` block as defined below. Specifies policy and settings for SSH access. Changing this forces a new Machine Learning Compute Instance to be created.
  final pulumi.Input<ComputeInstanceSsh?>? ssh,

  /// Virtual network subnet resource ID the compute nodes belong to. Changing this forces a new Machine Learning Compute Instance to be created.
  ///
  /// &gt; **Note:** The property `subnetResourceId` can be set only if the instance's workspace is not using Azure-managed networking.
  final pulumi.Input<String?>? subnetResourceId,

  /// A mapping of tags which should be assigned to the Machine Learning Compute Instance. Changing this forces a new Machine Learning Compute Instance to be created.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Virtual Machine Size. Changing this forces a new Machine Learning Compute Instance to be created.
  required final pulumi.Input<String> virtualMachineSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignToUser':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeInstanceAssignToUser,
            Map<String, dynamic>
          >(assignToUser, (value) => value.toMap()),
      'authorizationType': ?authorizationType,
      'description': ?description,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeInstanceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'localAuthEnabled': ?localAuthEnabled,
      'machineLearningWorkspaceId': machineLearningWorkspaceId,
      'name': ?name,
      'nodePublicIpEnabled': ?nodePublicIpEnabled,
      'ssh':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeInstanceSsh,
            Map<String, dynamic>
          >(ssh, (value) => value.toMap()),
      'subnetResourceId': ?subnetResourceId,
      'tags': ?tags,
      'virtualMachineSize': virtualMachineSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignToUser: pulumi.decodeOptionalObjectInput(
        map['assignToUser'],
        ComputeInstanceAssignToUser.fromMap,
      ),
      authorizationType: pulumi.decodeOptionalInput(
        map['authorizationType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ComputeInstanceIdentity.fromMap,
      ),
      localAuthEnabled: pulumi.decodeOptionalInput(
        map['localAuthEnabled'],
        pulumi.decodeBool,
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
      ssh: pulumi.decodeOptionalObjectInput(
        map['ssh'],
        ComputeInstanceSsh.fromMap,
      ),
      subnetResourceId: pulumi.decodeOptionalInput(
        map['subnetResourceId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualMachineSize: pulumi.decodeInput(
        map['virtualMachineSize'],
        pulumi.decodeString,
      ),
    );
  }
}
