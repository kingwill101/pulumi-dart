// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recovery_plan_action.dart';
import 'recovery_plan_protected_item.dart';

/// Recovery plan group details.
class const RecoveryPlanGroup({
  /// The end group actions.
  final pulumi.Input<List<RecoveryPlanAction>?>? endGroupActions,

  /// The group type.
  required final pulumi.Input<dynamic> groupType,

  /// The list of protected items.
  final pulumi.Input<List<RecoveryPlanProtectedItem>?>?
  replicationProtectedItems,

  /// The start group actions.
  final pulumi.Input<List<RecoveryPlanAction>?>? startGroupActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endGroupActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecoveryPlanAction>,
            List<Map<String, dynamic>>
          >(
            endGroupActions,
            (value) =>
                pulumi.Input.encodeList<
                  RecoveryPlanAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'groupType': groupType,
      'replicationProtectedItems':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecoveryPlanProtectedItem>,
            List<Map<String, dynamic>>
          >(
            replicationProtectedItems,
            (value) =>
                pulumi.Input.encodeList<
                  RecoveryPlanProtectedItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startGroupActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecoveryPlanAction>,
            List<Map<String, dynamic>>
          >(
            startGroupActions,
            (value) =>
                pulumi.Input.encodeList<
                  RecoveryPlanAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endGroupActions: pulumi.decodeOptionalInput(
        map['endGroupActions'],
        (value) => pulumi.decodeObjectList(value, RecoveryPlanAction.fromMap),
      ),
      groupType: pulumi.decodeInput(map['groupType'], (value) => value),
      replicationProtectedItems: pulumi.decodeOptionalInput(
        map['replicationProtectedItems'],
        (value) =>
            pulumi.decodeObjectList(value, RecoveryPlanProtectedItem.fromMap),
      ),
      startGroupActions: pulumi.decodeOptionalInput(
        map['startGroupActions'],
        (value) => pulumi.decodeObjectList(value, RecoveryPlanAction.fromMap),
      ),
    );
  }
}
