// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_trigger_schedule_schedule.dart';

/// Result data returned by getTriggerSchedule.
class const GetTriggerScheduleResult({
  /// Specifies if the Data Factory Schedule Trigger is activated.
  final bool? activated,

  /// List of tags that can be used for describing the Data Factory Schedule Trigger.
  final List<String>? annotations,
  final String? dataFactoryId,

  /// The Schedule Trigger's description.
  final String? description,

  /// The time the Schedule Trigger should end. The time will be represented in UTC.
  final String? endTime,

  /// The trigger frequency.
  final String? frequency,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The interval for how often the trigger occurs.
  final int? interval,
  final String? name,

  /// The Data Factory Pipeline name that the trigger will act on.
  final String? pipelineName,

  /// A `schedule` block as described below, which further specifies the recurrence schedule for the trigger.
  final List<GetTriggerScheduleSchedule>? schedules,

  /// The time the Schedule Trigger will start. The time will be represented in UTC.
  final String? startTime,

  /// The timezone of the start/end time.
  final String? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activated': ?activated,
      'annotations': ?annotations,
      'dataFactoryId': ?dataFactoryId,
      'description': ?description,
      'endTime': ?endTime,
      'frequency': ?frequency,
      'id': ?id,
      'interval': ?interval,
      'name': ?name,
      'pipelineName': ?pipelineName,
      'schedules': ?switch (schedules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTriggerScheduleSchedule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'startTime': ?startTime,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activated: pulumi.decodeOptional(map['activated'], pulumi.decodeBool),
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataFactoryId: pulumi.decodeOptional(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      frequency: pulumi.decodeOptional(map['frequency'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interval: pulumi.decodeOptional(map['interval'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pipelineName: pulumi.decodeOptional(
        map['pipelineName'],
        pulumi.decodeString,
      ),
      schedules: pulumi.decodeOptional(
        map['schedules'],
        (value) =>
            pulumi.decodeObjectList(value, GetTriggerScheduleSchedule.fromMap),
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      timeZone: pulumi.decodeOptional(map['timeZone'], pulumi.decodeString),
    );
  }
}
