// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The container state.
class const ContainerStateResponse({
  /// Human-readable status of this state.
  final pulumi.Input<String?>? detailStatus,

  /// The container exit code.
  final pulumi.Input<String?>? exitCode,

  /// Date/time when the container state finished.
  final pulumi.Input<String?>? finishTime,

  /// Date/time when the container state started.
  final pulumi.Input<String?>? startTime,

  /// The state of this container
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detailStatus': ?detailStatus,
      'exitCode': ?exitCode,
      'finishTime': ?finishTime,
      'startTime': ?startTime,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detailStatus: pulumi.decodeOptionalInput(
        map['detailStatus'],
        pulumi.decodeString,
      ),
      exitCode: pulumi.decodeOptionalInput(
        map['exitCode'],
        pulumi.decodeString,
      ),
      finishTime: pulumi.decodeOptionalInput(
        map['finishTime'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
