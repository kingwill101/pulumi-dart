// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'invocation_config_response.dart';
import 'scheduled_execution_record_response.dart';

/// Result data returned by getWorkflowConfig.
class const GetWorkflowConfigResult({
  /// Optional. Optional schedule (in cron format) for automatic execution of this workflow config.
  final String? cronSchedule,

  /// Optional. If left unset, a default InvocationConfig will be used.
  final InvocationConfigResponse? invocationConfig,

  /// The workflow config's name.
  final String? name,

  /// Records of the 10 most recent scheduled execution attempts, ordered in in descending order of `execution_time`. Updated whenever automatic creation of a workflow invocation is triggered by cron_schedule.
  final List<ScheduledExecutionRecordResponse>? recentScheduledExecutionRecords,

  /// The name of the release config whose release_compilation_result should be executed. Must be in the format `projects/*/locations/*/repositories/*/releaseConfigs/*`.
  final String? releaseConfig,

  /// Optional. Specifies the time zone to be used when interpreting cron_schedule. Must be a time zone name from the time zone database (https://en.wikipedia.org/wiki/List_of_tz_database_time_zones). If left unspecified, the default is UTC.
  final String? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cronSchedule': ?cronSchedule,
      'invocationConfig': ?invocationConfig?.toMap(),
      'name': ?name,
      'recentScheduledExecutionRecords':
          ?switch (recentScheduledExecutionRecords) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                ScheduledExecutionRecordResponse,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'releaseConfig': ?releaseConfig,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cronSchedule: pulumi.decodeOptional(
        map['cronSchedule'],
        pulumi.decodeString,
      ),
      invocationConfig: pulumi.decodeNullableObject(
        map['invocationConfig'],
        InvocationConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      recentScheduledExecutionRecords: pulumi.decodeOptional(
        map['recentScheduledExecutionRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduledExecutionRecordResponse.fromMap,
        ),
      ),
      releaseConfig: pulumi.decodeOptional(
        map['releaseConfig'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptional(map['timeZone'], pulumi.decodeString),
    );
  }
}
