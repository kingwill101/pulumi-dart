// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interval_unit.dart';

/// The trigger parameters update for the storage task assignment execution
class const TriggerParameters({
  /// When to end task execution. This is a required field when ExecutionTrigger.properties.type is 'OnSchedule'; this property should not be present when ExecutionTrigger.properties.type is 'RunOnce'
  final pulumi.Input<String?>? endBy,

  /// Run interval of task execution. This is a required field when ExecutionTrigger.properties.type is 'OnSchedule'; this property should not be present when ExecutionTrigger.properties.type is 'RunOnce'
  final pulumi.Input<int?>? interval,

  /// Run interval unit of task execution. This is a required field when ExecutionTrigger.properties.type is 'OnSchedule'; this property should not be present when ExecutionTrigger.properties.type is 'RunOnce'
  final pulumi.Input<IntervalUnit?>? intervalUnit,

  /// When to start task execution. This is a required field when ExecutionTrigger.properties.type is 'OnSchedule'; this property should not be present when ExecutionTrigger.properties.type is 'RunOnce'
  final pulumi.Input<String?>? startFrom,

  /// When to start task execution. This is a required field when ExecutionTrigger.properties.type is 'RunOnce'; this property should not be present when ExecutionTrigger.properties.type is 'OnSchedule'
  final pulumi.Input<String?>? startOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endBy': ?endBy,
      'interval': ?interval,
      'intervalUnit': ?pulumi.Input.mapOptionalInputValue<IntervalUnit, String>(
        intervalUnit,
        (value) => value.wireValue,
      ),
      'startFrom': ?startFrom,
      'startOn': ?startOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endBy: pulumi.decodeOptionalInput(map['endBy'], pulumi.decodeString),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      intervalUnit: pulumi.decodeEnumOptionalInput(
        map['intervalUnit'],
        IntervalUnit.fromValue,
      ),
      startFrom: pulumi.decodeOptionalInput(
        map['startFrom'],
        pulumi.decodeString,
      ),
      startOn: pulumi.decodeOptionalInput(map['startOn'], pulumi.decodeString),
    );
  }
}
