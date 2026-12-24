// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ContainerStateTerminated is a terminated state of a container.
class const ContainerStateTerminatedPatch({
  /// Container's ID in the format '&lt;type&gt;://&lt;container_id&gt;'
  final pulumi.Input<String?>? containerID,

  /// Exit status from the last termination of the container
  final pulumi.Input<int?>? exitCode,

  /// Time at which the container last terminated
  final pulumi.Input<String?>? finishedAt,

  /// Message regarding the last termination of the container
  final pulumi.Input<String?>? message,

  /// (brief) reason from the last termination of the container
  final pulumi.Input<String?>? reason,

  /// Signal from the last termination of the container
  final pulumi.Input<int?>? signal,

  /// Time at which previous execution of the container started
  final pulumi.Input<String?>? startedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerID': ?containerID,
      'exitCode': ?exitCode,
      'finishedAt': ?finishedAt,
      'message': ?message,
      'reason': ?reason,
      'signal': ?signal,
      'startedAt': ?startedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerID: pulumi.decodeOptionalInput(
        map['containerID'],
        pulumi.decodeString,
      ),
      exitCode: pulumi.decodeOptionalInput(map['exitCode'], pulumi.decodeInt),
      finishedAt: pulumi.decodeOptionalInput(
        map['finishedAt'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
      signal: pulumi.decodeOptionalInput(map['signal'], pulumi.decodeInt),
      startedAt: pulumi.decodeOptionalInput(
        map['startedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
