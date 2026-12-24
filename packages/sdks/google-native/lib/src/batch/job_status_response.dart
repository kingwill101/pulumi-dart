// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_event_response.dart';

/// Job status.
class const JobStatusResponse({
  /// The duration of time that the Job spent in status RUNNING.
  required final pulumi.Input<String> runDuration,

  /// Job state
  required final pulumi.Input<String> state,

  /// Job status events
  required final pulumi.Input<List<StatusEventResponse>> statusEvents,

  /// Aggregated task status for each TaskGroup in the Job. The map key is TaskGroup ID.
  required final pulumi.Input<Map<String, String>> taskGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'runDuration': runDuration,
      'state': state,
      'statusEvents':
          pulumi.Input.mapInputValue<
            List<StatusEventResponse>,
            List<Map<String, dynamic>>
          >(
            statusEvents,
            (value) =>
                pulumi.Input.encodeList<
                  StatusEventResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'taskGroups': taskGroups,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      runDuration: pulumi.decodeInput(map['runDuration'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      statusEvents: pulumi.decodeInput(
        map['statusEvents'],
        (value) => pulumi.decodeObjectList(value, StatusEventResponse.fromMap),
      ),
      taskGroups: pulumi.decodeInput(
        map['taskGroups'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
