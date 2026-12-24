// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PersistentVolumeStatus is the current status of a persistent volume.
class const PersistentVolumeStatusPatch({
  /// lastPhaseTransitionTime is the time the phase transitioned from one to another and automatically resets to current time everytime a volume phase transitions.
  final pulumi.Input<String?>? lastPhaseTransitionTime,

  /// message is a human-readable message indicating details about why the volume is in this state.
  final pulumi.Input<String?>? message,

  /// phase indicates if a volume is available, bound to a claim, or released by a claim. More info: https://kubernetes.io/docs/concepts/storage/persistent-volumes#phase
  final pulumi.Input<String?>? phase,

  /// reason is a brief CamelCase string that describes any failure and is meant for machine parsing and tidy display in the CLI.
  final pulumi.Input<String?>? reason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastPhaseTransitionTime': ?lastPhaseTransitionTime,
      'message': ?message,
      'phase': ?phase,
      'reason': ?reason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastPhaseTransitionTime: pulumi.decodeOptionalInput(
        map['lastPhaseTransitionTime'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      phase: pulumi.decodeOptionalInput(map['phase'], pulumi.decodeString),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
    );
  }
}
