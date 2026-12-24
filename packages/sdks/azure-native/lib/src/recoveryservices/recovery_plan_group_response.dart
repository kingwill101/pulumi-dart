// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recovery_plan_action_response.dart';
import 'recovery_plan_protected_item_response.dart';

/// Recovery plan group details.
class const RecoveryPlanGroupResponse({
  /// The end group actions.
  final pulumi.Input<List<RecoveryPlanActionResponse>?>? endGroupActions,

  /// The group type.
  required final pulumi.Input<String> groupType,

  /// The list of protected items.
  final pulumi.Input<List<RecoveryPlanProtectedItemResponse>?>?
  replicationProtectedItems,

  /// The start group actions.
  final pulumi.Input<List<RecoveryPlanActionResponse>?>? startGroupActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endGroupActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecoveryPlanActionResponse>,
            List<Map<String, dynamic>>
          >(
            endGroupActions,
            (value) =>
                pulumi.Input.encodeList<
                  RecoveryPlanActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'groupType': groupType,
      'replicationProtectedItems':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecoveryPlanProtectedItemResponse>,
            List<Map<String, dynamic>>
          >(
            replicationProtectedItems,
            (value) =>
                pulumi.Input.encodeList<
                  RecoveryPlanProtectedItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startGroupActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecoveryPlanActionResponse>,
            List<Map<String, dynamic>>
          >(
            startGroupActions,
            (value) =>
                pulumi.Input.encodeList<
                  RecoveryPlanActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endGroupActions: pulumi.decodeOptionalInput(
        map['endGroupActions'],
        (value) =>
            pulumi.decodeObjectList(value, RecoveryPlanActionResponse.fromMap),
      ),
      groupType: pulumi.decodeInput(map['groupType'], pulumi.decodeString),
      replicationProtectedItems: pulumi.decodeOptionalInput(
        map['replicationProtectedItems'],
        (value) => pulumi.decodeObjectList(
          value,
          RecoveryPlanProtectedItemResponse.fromMap,
        ),
      ),
      startGroupActions: pulumi.decodeOptionalInput(
        map['startGroupActions'],
        (value) =>
            pulumi.decodeObjectList(value, RecoveryPlanActionResponse.fromMap),
      ),
    );
  }
}
