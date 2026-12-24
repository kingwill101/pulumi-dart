// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BatchStateHistory({
  /// (Output)
  /// The state of the batch at this point in history. For possible values, see the [API documentation](https://cloud.google.com/dataproc-serverless/docs/reference/rest/v1/projects.locations.batches#State).
  final pulumi.Input<String?>? state,

  /// (Output)
  /// Details about the state at this point in history.
  final pulumi.Input<String?>? stateMessage,

  /// (Output)
  /// The time when the batch entered the historical state.
  final pulumi.Input<String?>? stateStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'state': ?state,
      'stateMessage': ?stateMessage,
      'stateStartTime': ?stateStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stateMessage: pulumi.decodeOptionalInput(
        map['stateMessage'],
        pulumi.decodeString,
      ),
      stateStartTime: pulumi.decodeOptionalInput(
        map['stateStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
