// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_event_parameters_response.dart';

class const EnterpriseCrmEventbusProtoTriggerCriteriaResponse({
  /// Standard filter expression, when true the workflow will be executed. If there's no trigger_criteria_task_implementation_class_name specified, the condition will be validated directly.
  required final pulumi.Input<String> condition,

  /// Optional. To be used in TaskConfig for the implementation class.
  required final pulumi.Input<EnterpriseCrmEventbusProtoEventParametersResponse>
  parameters,

  /// Optional. Implementation class name. The class should implement the “TypedTask” interface.
  required final pulumi.Input<String>
  triggerCriteriaTaskImplementationClassName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': condition,
      'parameters':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoEventParametersResponse,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'triggerCriteriaTaskImplementationClassName':
          triggerCriteriaTaskImplementationClassName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeInput(map['condition'], pulumi.decodeString),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        EnterpriseCrmEventbusProtoEventParametersResponse.fromMap,
      ),
      triggerCriteriaTaskImplementationClassName: pulumi.decodeInput(
        map['triggerCriteriaTaskImplementationClassName'],
        pulumi.decodeString,
      ),
    );
  }
}
