// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceTaskSet({
  /// ARN of the task set
  required final pulumi.Input<String> arn,

  /// Time when task set was created (RFC3339 format)
  required final pulumi.Input<String> createdAt,

  /// Task set ID
  required final pulumi.Input<String> id,

  /// Number of pending tasks
  required final pulumi.Input<int> pendingCount,

  /// Number of running tasks
  required final pulumi.Input<int> runningCount,

  /// Stability status of the task set
  required final pulumi.Input<String> stabilityStatus,

  /// Task set status
  required final pulumi.Input<String> status,

  /// Task definition ARN
  required final pulumi.Input<String> taskDefinition,

  /// Time when task set was last updated (RFC3339 format)
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'createdAt': createdAt,
      'id': id,
      'pendingCount': pendingCount,
      'runningCount': runningCount,
      'stabilityStatus': stabilityStatus,
      'status': status,
      'taskDefinition': taskDefinition,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      pendingCount: pulumi.decodeInput(map['pendingCount'], pulumi.decodeInt),
      runningCount: pulumi.decodeInput(map['runningCount'], pulumi.decodeInt),
      stabilityStatus: pulumi.decodeInput(
        map['stabilityStatus'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      taskDefinition: pulumi.decodeInput(
        map['taskDefinition'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
