// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_get_trigger_schedules_get_trigger_schedules_args_doc}
/// Arguments for getTriggerSchedules.
/// {@endtemplate}
/// {@macro pulumi_datafactory_get_trigger_schedules_get_trigger_schedules_args_doc}
class const GetTriggerSchedulesArgs({
  /// The ID of the Azure Data Factory to fetch trigger schedules from.
  required final pulumi.Input<String> dataFactoryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataFactoryId': dataFactoryId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
    );
  }
}
