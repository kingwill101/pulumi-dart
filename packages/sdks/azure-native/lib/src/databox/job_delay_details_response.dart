// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Job Delay Notification details
class const JobDelayDetailsResponse({
  /// Description of the delay.
  required final pulumi.Input<String> description,

  /// Delay Error code
  required final pulumi.Input<String> errorCode,

  /// Timestamp when the delay notification was resolved.
  required final pulumi.Input<String> resolutionTime,

  /// Timestamp when the delay notification was created.
  required final pulumi.Input<String> startTime,

  /// Status of notification
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'errorCode': errorCode,
      'resolutionTime': resolutionTime,
      'startTime': startTime,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeString),
      resolutionTime: pulumi.decodeInput(
        map['resolutionTime'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
