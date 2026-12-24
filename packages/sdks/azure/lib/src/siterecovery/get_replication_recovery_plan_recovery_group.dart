// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_replication_recovery_plan_recovery_group_post_action.dart';
import 'get_replication_recovery_plan_recovery_group_pre_action.dart';

class const GetReplicationRecoveryPlanRecoveryGroup({
  /// one or more `action` block. which will be executed after the group recovery.
  required final pulumi.Input<
    List<List<GetReplicationRecoveryPlanRecoveryGroupPostAction>>
  >
  postActions,

  /// one or more `action` block. which will be executed before the group recovery.
  required final pulumi.Input<
    List<List<GetReplicationRecoveryPlanRecoveryGroupPreAction>>
  >
  preActions,

  /// one or more id of protected VM.
  required final pulumi.Input<List<String>> replicatedProtectedItems,

  /// Type of the action detail.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postActions':
          pulumi.Input.mapInputValue<
            List<List<GetReplicationRecoveryPlanRecoveryGroupPostAction>>,
            List<List<Map<String, dynamic>>>
          >(
            postActions,
            (value) =>
                pulumi.Input.encodeList<
                  List<GetReplicationRecoveryPlanRecoveryGroupPostAction>,
                  List<Map<String, dynamic>>
                >(
                  value,
                  (value) =>
                      pulumi.Input.encodeList<
                        GetReplicationRecoveryPlanRecoveryGroupPostAction,
                        Map<String, dynamic>
                      >(value, (value) => value.toMap()),
                ),
          ),
      'preActions':
          pulumi.Input.mapInputValue<
            List<List<GetReplicationRecoveryPlanRecoveryGroupPreAction>>,
            List<List<Map<String, dynamic>>>
          >(
            preActions,
            (value) =>
                pulumi.Input.encodeList<
                  List<GetReplicationRecoveryPlanRecoveryGroupPreAction>,
                  List<Map<String, dynamic>>
                >(
                  value,
                  (value) =>
                      pulumi.Input.encodeList<
                        GetReplicationRecoveryPlanRecoveryGroupPreAction,
                        Map<String, dynamic>
                      >(value, (value) => value.toMap()),
                ),
          ),
      'replicatedProtectedItems': replicatedProtectedItems,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postActions: pulumi.decodeInput(
        map['postActions'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeObjectList(
            value,
            GetReplicationRecoveryPlanRecoveryGroupPostAction.fromMap,
          ),
        ),
      ),
      preActions: pulumi.decodeInput(
        map['preActions'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeObjectList(
            value,
            GetReplicationRecoveryPlanRecoveryGroupPreAction.fromMap,
          ),
        ),
      ),
      replicatedProtectedItems: pulumi.decodeInput(
        map['replicatedProtectedItems'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
