// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_recovery_plan_boot_recovery_group_post_action.dart';
import 'replication_recovery_plan_boot_recovery_group_pre_action.dart';

class const ReplicationRecoveryPlanBootRecoveryGroup({
  /// one or more `action` block as defined below. which will be executed after the group recovery.
  final pulumi.Input<List<ReplicationRecoveryPlanBootRecoveryGroupPostAction>?>?
  postActions,

  /// one or more `action` block as defined below. which will be executed before the group recovery.
  final pulumi.Input<List<ReplicationRecoveryPlanBootRecoveryGroupPreAction>?>?
  preActions,

  /// One or more protected VM IDs.
  final pulumi.Input<List<String>?>? replicatedProtectedItems,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReplicationRecoveryPlanBootRecoveryGroupPostAction>,
            List<Map<String, dynamic>>
          >(
            postActions,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicationRecoveryPlanBootRecoveryGroupPostAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'preActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReplicationRecoveryPlanBootRecoveryGroupPreAction>,
            List<Map<String, dynamic>>
          >(
            preActions,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicationRecoveryPlanBootRecoveryGroupPreAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'replicatedProtectedItems': ?replicatedProtectedItems,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postActions: pulumi.decodeOptionalInput(
        map['postActions'],
        (value) => pulumi.decodeObjectList(
          value,
          ReplicationRecoveryPlanBootRecoveryGroupPostAction.fromMap,
        ),
      ),
      preActions: pulumi.decodeOptionalInput(
        map['preActions'],
        (value) => pulumi.decodeObjectList(
          value,
          ReplicationRecoveryPlanBootRecoveryGroupPreAction.fromMap,
        ),
      ),
      replicatedProtectedItems: pulumi.decodeOptionalInput(
        map['replicatedProtectedItems'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
