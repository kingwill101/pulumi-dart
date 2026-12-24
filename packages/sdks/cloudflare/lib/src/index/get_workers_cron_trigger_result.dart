// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_cron_trigger_schedule.dart';

/// Result data returned by getWorkersCronTrigger.
class const GetWorkersCronTriggerResult({
  /// Identifier.
  final String? accountId,

  /// Name of the script.
  final String? id,
  final List<GetWorkersCronTriggerSchedule>? schedules,

  /// Name of the script.
  final String? scriptName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'schedules': ?switch (schedules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkersCronTriggerSchedule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'scriptName': ?scriptName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      schedules: pulumi.decodeOptional(
        map['schedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkersCronTriggerSchedule.fromMap,
        ),
      ),
      scriptName: pulumi.decodeOptional(map['scriptName'], pulumi.decodeString),
    );
  }
}
