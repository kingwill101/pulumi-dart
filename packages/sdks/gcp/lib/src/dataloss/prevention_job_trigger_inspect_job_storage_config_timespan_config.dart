// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_job_trigger_inspect_job_storage_config_timespan_config_timestamp_field.dart';

class const PreventionJobTriggerInspectJobStorageConfigTimespanConfig({
  /// When the job is started by a JobTrigger we will automatically figure out a valid startTime to avoid
  /// scanning files that have not been modified since the last time the JobTrigger executed. This will
  /// be based on the time of the execution of the last run of the JobTrigger or the timespan endTime
  /// used in the last run of the JobTrigger.
  final pulumi.Input<bool?>? enableAutoPopulationOfTimespanConfig,

  /// Exclude files, tables, or rows newer than this value. If not set, no upper time limit is applied.
  final pulumi.Input<String?>? endTime,

  /// Exclude files, tables, or rows older than this value. If not set, no lower time limit is applied.
  final pulumi.Input<String?>? startTime,

  /// Specification of the field containing the timestamp of scanned items.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionJobTriggerInspectJobStorageConfigTimespanConfigTimestampField?
  >?
  timestampField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableAutoPopulationOfTimespanConfig':
          ?enableAutoPopulationOfTimespanConfig,
      'endTime': ?endTime,
      'startTime': ?startTime,
      'timestampField':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionJobTriggerInspectJobStorageConfigTimespanConfigTimestampField,
            Map<String, dynamic>
          >(timestampField, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableAutoPopulationOfTimespanConfig: pulumi.decodeOptionalInput(
        map['enableAutoPopulationOfTimespanConfig'],
        pulumi.decodeBool,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      timestampField: pulumi.decodeOptionalObjectInput(
        map['timestampField'],
        PreventionJobTriggerInspectJobStorageConfigTimespanConfigTimestampField
            .fromMap,
      ),
    );
  }
}
