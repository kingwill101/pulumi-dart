// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// StorageHealthCondition represents an adverse health condition reported by a CSI driver for its storage backend on a node.
class const StorageHealthConditionPatch({
  /// accessMode is the access mode affected. Nil means all access modes are affected.
  final pulumi.Input<String?>? accessMode,

  /// lastTransitionTime is when this condition first appeared at its current state.
  final pulumi.Input<String?>? lastTransitionTime,

  /// message is a human-readable description. Maximum permitted length of a message is 1024 characters.
  final pulumi.Input<String?>? message,

  /// reason is a brief CamelCase machine-parseable reason. Maximum permitted length of a reason is 256 characters.
  final pulumi.Input<String?>? reason,

  /// status is the health status category. One of "StorageUnreachable", "StorageDegraded".
  final pulumi.Input<String?>? status,

  /// volumeMode is the volume mode affected. Nil means both are affected.
  final pulumi.Input<String?>? volumeMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessMode': ?accessMode,
      'lastTransitionTime': ?lastTransitionTime,
      'message': ?message,
      'reason': ?reason,
      'status': ?status,
      'volumeMode': ?volumeMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessMode: pulumi.decodeOptionalInput(
        map['accessMode'],
        pulumi.decodeString,
      ),
      lastTransitionTime: pulumi.decodeOptionalInput(
        map['lastTransitionTime'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      volumeMode: pulumi.decodeOptionalInput(
        map['volumeMode'],
        pulumi.decodeString,
      ),
    );
  }
}
