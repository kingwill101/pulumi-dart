// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource stage details.
class const StageDetailsResponse({
  /// Display name of the resource stage.
  required final pulumi.Input<String> displayName,

  /// Stage name.
  required final pulumi.Input<String> stageName,

  /// Stage status.
  required final pulumi.Input<String> stageStatus,

  /// Stage start time.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'stageName': stageName,
      'stageStatus': stageStatus,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      stageName: pulumi.decodeInput(map['stageName'], pulumi.decodeString),
      stageStatus: pulumi.decodeInput(map['stageStatus'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
