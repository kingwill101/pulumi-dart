// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_parameters.dart';
import 'trigger_type.dart';

/// Execution trigger for storage task assignment
class const ExecutionTrigger({
  /// The trigger parameters of the storage task assignment execution
  required final pulumi.Input<TriggerParameters> parameters,

  /// The trigger type of the storage task assignment execution
  required final pulumi.Input<TriggerType> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          pulumi.Input.mapInputValue<TriggerParameters, Map<String, dynamic>>(
            parameters,
            (value) => value.toMap(),
          ),
      'type': pulumi.Input.mapInputValue<TriggerType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        TriggerParameters.fromMap,
      ),
      type: pulumi.decodeEnumInput(map['type'], TriggerType.fromValue),
    );
  }
}
