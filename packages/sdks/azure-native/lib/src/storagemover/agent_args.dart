// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'upload_limit_schedule.dart';

/// {@template pulumi_storagemover_agent_args_doc}
/// The set of arguments for Agent.
/// {@endtemplate}
/// {@macro pulumi_storagemover_agent_args_doc}
class const AgentArgs({
  /// The name of the Agent resource.
  final pulumi.Input<String?>? agentName,

  /// The fully qualified resource ID of the Hybrid Compute resource for the Agent.
  required final pulumi.Input<String> arcResourceId,

  /// The VM UUID of the Hybrid Compute resource for the Agent.
  required final pulumi.Input<String> arcVmUuid,

  /// A description for the Agent.
  final pulumi.Input<String?>? description,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Storage Mover resource.
  required final pulumi.Input<String> storageMoverName,

  /// The WAN-link upload limit schedule that applies to any Job Run the agent executes. Data plane operations (migrating files) are affected. Control plane operations ensure seamless migration functionality and are not limited by this schedule. The schedule is interpreted with the agent's local time.
  final pulumi.Input<UploadLimitSchedule?>? uploadLimitSchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentName': ?agentName,
      'arcResourceId': arcResourceId,
      'arcVmUuid': arcVmUuid,
      'description': ?description,
      'resourceGroupName': resourceGroupName,
      'storageMoverName': storageMoverName,
      'uploadLimitSchedule':
          ?pulumi.Input.mapOptionalInputValue<
            UploadLimitSchedule,
            Map<String, dynamic>
          >(uploadLimitSchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentName: pulumi.decodeOptionalInput(
        map['agentName'],
        pulumi.decodeString,
      ),
      arcResourceId: pulumi.decodeInput(
        map['arcResourceId'],
        pulumi.decodeString,
      ),
      arcVmUuid: pulumi.decodeInput(map['arcVmUuid'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageMoverName: pulumi.decodeInput(
        map['storageMoverName'],
        pulumi.decodeString,
      ),
      uploadLimitSchedule: pulumi.decodeOptionalObjectInput(
        map['uploadLimitSchedule'],
        UploadLimitSchedule.fromMap,
      ),
    );
  }
}
