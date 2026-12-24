// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_event_parameters.dart';

class const EnterpriseCrmEventbusProtoTriggerCriteria({
  /// Standard filter expression, when true the workflow will be executed. If there's no trigger_criteria_task_implementation_class_name specified, the condition will be validated directly.
  required final pulumi.Input<String> condition,

  /// Optional. To be used in TaskConfig for the implementation class.
  final pulumi.Input<EnterpriseCrmEventbusProtoEventParameters?>? parameters,

  /// Optional. Implementation class name. The class should implement the “TypedTask” interface.
  final pulumi.Input<String?>? triggerCriteriaTaskImplementationClassName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': condition,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoEventParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'triggerCriteriaTaskImplementationClassName':
          ?triggerCriteriaTaskImplementationClassName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeInput(map['condition'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalObjectInput(
        map['parameters'],
        EnterpriseCrmEventbusProtoEventParameters.fromMap,
      ),
      triggerCriteriaTaskImplementationClassName: pulumi.decodeOptionalInput(
        map['triggerCriteriaTaskImplementationClassName'],
        pulumi.decodeString,
      ),
    );
  }
}
