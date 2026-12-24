// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'execution_target_response.dart';
import 'execution_trigger_response.dart';

/// Execution context of the storage task assignment.
class const StorageTaskAssignmentExecutionContextResponse({
  /// Execution target of the storage task assignment
  final pulumi.Input<ExecutionTargetResponse?>? target,

  /// Execution trigger of the storage task assignment
  required final pulumi.Input<ExecutionTriggerResponse> trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            ExecutionTargetResponse,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
      'trigger':
          pulumi.Input.mapInputValue<
            ExecutionTriggerResponse,
            Map<String, dynamic>
          >(trigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        ExecutionTargetResponse.fromMap,
      ),
      trigger: pulumi.decodeObjectInput(
        map['trigger'],
        ExecutionTriggerResponse.fromMap,
      ),
    );
  }
}
