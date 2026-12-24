// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The container instance state.
class const ContainerStateResponse({
  /// The human-readable status of the container instance state.
  required final pulumi.Input<String> detailStatus,

  /// The container instance exit codes correspond to those from the `docker run` command.
  required final pulumi.Input<int> exitCode,

  /// The date-time when the container instance state finished.
  required final pulumi.Input<String> finishTime,

  /// The date-time when the container instance state started.
  required final pulumi.Input<String> startTime,

  /// The state of the container instance.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detailStatus': detailStatus,
      'exitCode': exitCode,
      'finishTime': finishTime,
      'startTime': startTime,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detailStatus: pulumi.decodeInput(
        map['detailStatus'],
        pulumi.decodeString,
      ),
      exitCode: pulumi.decodeInput(map['exitCode'], pulumi.decodeInt),
      finishTime: pulumi.decodeInput(map['finishTime'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
