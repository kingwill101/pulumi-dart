// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dataproc job status.
class const JobStatusResponseDataprocV1beta2({
  /// Optional Job state details, such as an error description if the state is ERROR.
  required final pulumi.Input<String> details,

  /// A state message specifying the overall job state.
  required final pulumi.Input<String> state,

  /// The time when this state was entered.
  required final pulumi.Input<String> stateStartTime,

  /// Additional state information, which includes status reported by the agent.
  required final pulumi.Input<String> substate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': details,
      'state': state,
      'stateStartTime': stateStartTime,
      'substate': substate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeInput(map['details'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      stateStartTime: pulumi.decodeInput(
        map['stateStartTime'],
        pulumi.decodeString,
      ),
      substate: pulumi.decodeInput(map['substate'], pulumi.decodeString),
    );
  }
}
