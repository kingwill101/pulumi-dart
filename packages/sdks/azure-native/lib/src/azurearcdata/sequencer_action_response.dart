// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The sequencer action details.
class const SequencerActionResponse({
  /// The unique identifier of the sequencer action.
  final pulumi.Input<String?>? actionId,

  /// The result of the sequencer action.
  final pulumi.Input<String?>? result,

  /// The state of the sequencer action.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionId': ?actionId,
      'result': ?result,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionId: pulumi.decodeOptionalInput(
        map['actionId'],
        pulumi.decodeString,
      ),
      result: pulumi.decodeOptionalInput(map['result'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
