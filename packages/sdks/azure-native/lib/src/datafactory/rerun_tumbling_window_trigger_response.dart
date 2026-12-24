// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Trigger that schedules pipeline reruns for all fixed time interval windows from a requested start time to requested end time.
class const RerunTumblingWindowTriggerResponse({
  /// List of tags that can be used for describing the trigger.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Trigger description.
  final pulumi.Input<String?>? description,

  /// The parent trigger reference.
  required final pulumi.Input<dynamic> parentTrigger,

  /// The end time for the time period for which restatement is initiated. Only UTC time is currently supported.
  required final pulumi.Input<String> requestedEndTime,

  /// The start time for the time period for which restatement is initiated. Only UTC time is currently supported.
  required final pulumi.Input<String> requestedStartTime,

  /// The max number of parallel time windows (ready for execution) for which a rerun is triggered.
  required final pulumi.Input<int> rerunConcurrency,

  /// Indicates if trigger is running or not. Updated when Start/Stop APIs are called on the Trigger.
  required final pulumi.Input<String> runtimeState,

  /// Trigger type.
  /// Expected value is 'RerunTumblingWindowTrigger'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'description': ?description,
      'parentTrigger': parentTrigger,
      'requestedEndTime': requestedEndTime,
      'requestedStartTime': requestedStartTime,
      'rerunConcurrency': rerunConcurrency,
      'runtimeState': runtimeState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      parentTrigger: pulumi.decodeInput(map['parentTrigger'], (value) => value),
      requestedEndTime: pulumi.decodeInput(
        map['requestedEndTime'],
        pulumi.decodeString,
      ),
      requestedStartTime: pulumi.decodeInput(
        map['requestedStartTime'],
        pulumi.decodeString,
      ),
      rerunConcurrency: pulumi.decodeInput(
        map['rerunConcurrency'],
        pulumi.decodeInt,
      ),
      runtimeState: pulumi.decodeInput(
        map['runtimeState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
