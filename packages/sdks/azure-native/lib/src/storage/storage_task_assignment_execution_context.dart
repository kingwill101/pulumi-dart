// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'execution_target.dart';
import 'execution_trigger.dart';

/// Execution context of the storage task assignment.
class const StorageTaskAssignmentExecutionContext({
  /// Execution target of the storage task assignment
  final pulumi.Input<ExecutionTarget?>? target,

  /// Execution trigger of the storage task assignment
  required final pulumi.Input<ExecutionTrigger> trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            ExecutionTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
      'trigger':
          pulumi.Input.mapInputValue<ExecutionTrigger, Map<String, dynamic>>(
            trigger,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        ExecutionTarget.fromMap,
      ),
      trigger: pulumi.decodeObjectInput(
        map['trigger'],
        ExecutionTrigger.fromMap,
      ),
    );
  }
}
