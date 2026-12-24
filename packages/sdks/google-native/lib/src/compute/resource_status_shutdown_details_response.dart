// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_response.dart';

/// Specifies if the instance is in `SHUTTING_DOWN` state or there is a instance stopping scheduled.
class const ResourceStatusShutdownDetailsResponse({
  /// Duration for graceful shutdown. Only applicable when `stop_state=SHUTTING_DOWN`.
  required final pulumi.Input<DurationResponse> maxDuration,

  /// Past timestamp indicating the beginning of current `stopState` in RFC3339 text format.
  required final pulumi.Input<String> requestTimestamp,

  /// Current stopping state of the instance.
  required final pulumi.Input<String> stopState,

  /// Target instance state.
  required final pulumi.Input<String> targetState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxDuration':
          pulumi.Input.mapInputValue<DurationResponse, Map<String, dynamic>>(
            maxDuration,
            (value) => value.toMap(),
          ),
      'requestTimestamp': requestTimestamp,
      'stopState': stopState,
      'targetState': targetState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxDuration: pulumi.decodeObjectInput(
        map['maxDuration'],
        DurationResponse.fromMap,
      ),
      requestTimestamp: pulumi.decodeInput(
        map['requestTimestamp'],
        pulumi.decodeString,
      ),
      stopState: pulumi.decodeInput(map['stopState'], pulumi.decodeString),
      targetState: pulumi.decodeInput(map['targetState'], pulumi.decodeString),
    );
  }
}
