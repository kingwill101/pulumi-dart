// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_parameters_response.dart';

/// Execution trigger for storage task assignment
class const ExecutionTriggerResponse({
  /// The trigger parameters of the storage task assignment execution
  required final pulumi.Input<TriggerParametersResponse> parameters,

  /// The trigger type of the storage task assignment execution
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          pulumi.Input.mapInputValue<
            TriggerParametersResponse,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        TriggerParametersResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
