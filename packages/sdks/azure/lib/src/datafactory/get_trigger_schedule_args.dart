// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_get_trigger_schedule_get_trigger_schedule_args_doc}
/// Arguments for getTriggerSchedule.
/// {@endtemplate}
/// {@macro pulumi_datafactory_get_trigger_schedule_get_trigger_schedule_args_doc}
class const GetTriggerScheduleArgs({
  /// The ID of the Azure Data Factory to fetch trigger schedule from.
  required final pulumi.Input<String> dataFactoryId,

  /// The name of the trigger schedule.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataFactoryId': dataFactoryId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
