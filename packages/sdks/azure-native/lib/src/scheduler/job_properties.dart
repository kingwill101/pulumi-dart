// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_action.dart';
import 'job_recurrence.dart';
import 'job_state.dart';

class const JobProperties({
  /// Gets or sets the job action.
  final pulumi.Input<JobAction?>? action,

  /// Gets or sets the job recurrence.
  final pulumi.Input<JobRecurrence?>? recurrence,

  /// Gets or sets the job start time.
  final pulumi.Input<String?>? startTime,

  /// Gets or set the job state.
  final pulumi.Input<JobState?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<JobAction, Map<String, dynamic>>(
            action,
            (value) => value.toMap(),
          ),
      'recurrence':
          ?pulumi.Input.mapOptionalInputValue<
            JobRecurrence,
            Map<String, dynamic>
          >(recurrence, (value) => value.toMap()),
      'startTime': ?startTime,
      'state': ?pulumi.Input.mapOptionalInputValue<JobState, String>(
        state,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        JobAction.fromMap,
      ),
      recurrence: pulumi.decodeOptionalObjectInput(
        map['recurrence'],
        JobRecurrence.fromMap,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeEnumOptionalInput(map['state'], JobState.fromValue),
    );
  }
}
