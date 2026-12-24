// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_trigger_recurrence_response.dart';

/// The batch release criteria.
class const BatchReleaseCriteriaResponse({
  /// The batch size in bytes.
  final pulumi.Input<int?>? batchSize,

  /// The message count.
  final pulumi.Input<int?>? messageCount,

  /// The recurrence.
  final pulumi.Input<WorkflowTriggerRecurrenceResponse?>? recurrence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchSize': ?batchSize,
      'messageCount': ?messageCount,
      'recurrence':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTriggerRecurrenceResponse,
            Map<String, dynamic>
          >(recurrence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchSize: pulumi.decodeOptionalInput(map['batchSize'], pulumi.decodeInt),
      messageCount: pulumi.decodeOptionalInput(
        map['messageCount'],
        pulumi.decodeInt,
      ),
      recurrence: pulumi.decodeOptionalObjectInput(
        map['recurrence'],
        WorkflowTriggerRecurrenceResponse.fromMap,
      ),
    );
  }
}
