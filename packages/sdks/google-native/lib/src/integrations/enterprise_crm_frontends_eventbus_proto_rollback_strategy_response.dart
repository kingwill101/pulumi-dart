// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_frontends_eventbus_proto_event_parameters_response.dart';

/// Next available id: 4
class const EnterpriseCrmFrontendsEventbusProtoRollbackStrategyResponse({
  /// Optional. The customized parameters the user can pass to this task.
  required final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoEventParametersResponse
  >
  parameters,

  /// This is the name of the task that needs to be executed upon rollback of this task.
  required final pulumi.Input<String> rollbackTaskImplementationClassName,

  /// These are the tasks numbers of the tasks whose `rollback_strategy.rollback_task_implementation_class_name` needs to be executed upon failure of this task.
  required final pulumi.Input<List<String>> taskNumbersToRollback,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          pulumi.Input.mapInputValue<
            EnterpriseCrmFrontendsEventbusProtoEventParametersResponse,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'rollbackTaskImplementationClassName':
          rollbackTaskImplementationClassName,
      'taskNumbersToRollback': taskNumbersToRollback,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        EnterpriseCrmFrontendsEventbusProtoEventParametersResponse.fromMap,
      ),
      rollbackTaskImplementationClassName: pulumi.decodeInput(
        map['rollbackTaskImplementationClassName'],
        pulumi.decodeString,
      ),
      taskNumbersToRollback: pulumi.decodeInput(
        map['taskNumbersToRollback'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
