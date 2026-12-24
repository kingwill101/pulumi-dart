// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the latest status of running an image template
class const ImageTemplateLastRunStatusResponse({
  /// End time of the last run (UTC)
  final pulumi.Input<String?>? endTime,

  /// Verbose information about the last run state
  final pulumi.Input<String?>? message,

  /// State of the last run
  final pulumi.Input<String?>? runState,

  /// Sub-state of the last run
  final pulumi.Input<String?>? runSubState,

  /// Start time of the last run (UTC)
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'message': ?message,
      'runState': ?runState,
      'runSubState': ?runSubState,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      runState: pulumi.decodeOptionalInput(
        map['runState'],
        pulumi.decodeString,
      ),
      runSubState: pulumi.decodeOptionalInput(
        map['runSubState'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
