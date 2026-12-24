// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_combined_condition_response.dart';

/// The task that is next in line to be executed, if the condition specified evaluated to true.
class const EnterpriseCrmEventbusProtoNextTaskResponse({
  /// Combined condition for this task to become an eligible next task. Each of these combined_conditions are joined with logical OR. DEPRECATED: use `condition`
  required final pulumi.Input<
    List<EnterpriseCrmEventbusProtoCombinedConditionResponse>
  >
  combinedConditions,

  /// Standard filter expression for this task to become an eligible next task.
  required final pulumi.Input<String> condition,

  /// User-provided description intended to give more business context about the next task edge or condition.
  required final pulumi.Input<String> description,

  /// User-provided label that is attached to this edge in the UI.
  required final pulumi.Input<String> label,

  /// ID of the next task.
  required final pulumi.Input<String> taskConfigId,

  /// Task number of the next task.
  required final pulumi.Input<String> taskNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'combinedConditions':
          pulumi.Input.mapInputValue<
            List<EnterpriseCrmEventbusProtoCombinedConditionResponse>,
            List<Map<String, dynamic>>
          >(
            combinedConditions,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmEventbusProtoCombinedConditionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'condition': condition,
      'description': description,
      'label': label,
      'taskConfigId': taskConfigId,
      'taskNumber': taskNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      combinedConditions: pulumi.decodeInput(
        map['combinedConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmEventbusProtoCombinedConditionResponse.fromMap,
        ),
      ),
      condition: pulumi.decodeInput(map['condition'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      taskConfigId: pulumi.decodeInput(
        map['taskConfigId'],
        pulumi.decodeString,
      ),
      taskNumber: pulumi.decodeInput(map['taskNumber'], pulumi.decodeString),
    );
  }
}
