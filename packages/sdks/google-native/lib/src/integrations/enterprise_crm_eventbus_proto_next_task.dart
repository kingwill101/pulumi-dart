// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_combined_condition.dart';

/// The task that is next in line to be executed, if the condition specified evaluated to true.
class const EnterpriseCrmEventbusProtoNextTask({
  /// Combined condition for this task to become an eligible next task. Each of these combined_conditions are joined with logical OR. DEPRECATED: use `condition`
  final pulumi.Input<List<EnterpriseCrmEventbusProtoCombinedCondition>?>?
  combinedConditions,

  /// Standard filter expression for this task to become an eligible next task.
  final pulumi.Input<String?>? condition,

  /// User-provided description intended to give more business context about the next task edge or condition.
  final pulumi.Input<String?>? description,

  /// User-provided label that is attached to this edge in the UI.
  final pulumi.Input<String?>? label,

  /// ID of the next task.
  final pulumi.Input<String?>? taskConfigId,

  /// Task number of the next task.
  final pulumi.Input<String?>? taskNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'combinedConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnterpriseCrmEventbusProtoCombinedCondition>,
            List<Map<String, dynamic>>
          >(
            combinedConditions,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmEventbusProtoCombinedCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'condition': ?condition,
      'description': ?description,
      'label': ?label,
      'taskConfigId': ?taskConfigId,
      'taskNumber': ?taskNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      combinedConditions: pulumi.decodeOptionalInput(
        map['combinedConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmEventbusProtoCombinedCondition.fromMap,
        ),
      ),
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      taskConfigId: pulumi.decodeOptionalInput(
        map['taskConfigId'],
        pulumi.decodeString,
      ),
      taskNumber: pulumi.decodeOptionalInput(
        map['taskNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
