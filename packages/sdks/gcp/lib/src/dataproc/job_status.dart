// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobStatus({
  /// Optional job state details, such as an error description if the state is ERROR.
  final pulumi.Input<String?>? details,

  /// A state message specifying the overall job state.
  final pulumi.Input<String?>? state,

  /// The time when this state was entered.
  final pulumi.Input<String?>? stateStartTime,

  /// Additional state information, which includes status reported by the agent.
  final pulumi.Input<String?>? substate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': ?details,
      'state': ?state,
      'stateStartTime': ?stateStartTime,
      'substate': ?substate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeOptionalInput(map['details'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stateStartTime: pulumi.decodeOptionalInput(
        map['stateStartTime'],
        pulumi.decodeString,
      ),
      substate: pulumi.decodeOptionalInput(
        map['substate'],
        pulumi.decodeString,
      ),
    );
  }
}
