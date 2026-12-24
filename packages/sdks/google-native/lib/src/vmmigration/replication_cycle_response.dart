// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cycle_step_response.dart';
import 'migration_warning_response.dart';
import 'status_response.dart';

/// ReplicationCycle contains information about the current replication cycle status.
class const ReplicationCycleResponse({
  /// The cycle's ordinal number.
  required final pulumi.Input<int> cycleNumber,

  /// The time the replication cycle has ended.
  required final pulumi.Input<String> endTime,

  /// Provides details on the state of the cycle in case of an error.
  required final pulumi.Input<StatusResponse> error,

  /// The identifier of the ReplicationCycle.
  required final pulumi.Input<String> name,

  /// The current progress in percentage of this cycle. Was replaced by 'steps' field, which breaks down the cycle progression more accurately.
  required final pulumi.Input<int> progressPercent,

  /// The time the replication cycle has started.
  required final pulumi.Input<String> startTime,

  /// State of the ReplicationCycle.
  required final pulumi.Input<String> state,

  /// The cycle's steps list representing its progress.
  required final pulumi.Input<List<CycleStepResponse>> steps,

  /// The accumulated duration the replication cycle was paused.
  required final pulumi.Input<String> totalPauseDuration,

  /// Warnings that occurred during the cycle.
  required final pulumi.Input<List<MigrationWarningResponse>> warnings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cycleNumber': cycleNumber,
      'endTime': endTime,
      'error': pulumi.Input.mapInputValue<StatusResponse, Map<String, dynamic>>(
        error,
        (value) => value.toMap(),
      ),
      'name': name,
      'progressPercent': progressPercent,
      'startTime': startTime,
      'state': state,
      'steps':
          pulumi.Input.mapInputValue<
            List<CycleStepResponse>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<
                  CycleStepResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'totalPauseDuration': totalPauseDuration,
      'warnings':
          pulumi.Input.mapInputValue<
            List<MigrationWarningResponse>,
            List<Map<String, dynamic>>
          >(
            warnings,
            (value) =>
                pulumi.Input.encodeList<
                  MigrationWarningResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cycleNumber: pulumi.decodeInput(map['cycleNumber'], pulumi.decodeInt),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      error: pulumi.decodeObjectInput(map['error'], StatusResponse.fromMap),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      progressPercent: pulumi.decodeInput(
        map['progressPercent'],
        pulumi.decodeInt,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      steps: pulumi.decodeInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(value, CycleStepResponse.fromMap),
      ),
      totalPauseDuration: pulumi.decodeInput(
        map['totalPauseDuration'],
        pulumi.decodeString,
      ),
      warnings: pulumi.decodeInput(
        map['warnings'],
        (value) =>
            pulumi.decodeObjectList(value, MigrationWarningResponse.fromMap),
      ),
    );
  }
}
