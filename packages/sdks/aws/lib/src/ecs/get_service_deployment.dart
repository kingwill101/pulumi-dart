// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceDeployment({
  /// Time when task set was created (RFC3339 format)
  required final pulumi.Input<String> createdAt,

  /// Desired number of tasks
  required final pulumi.Input<int> desiredCount,

  /// Task set ID
  required final pulumi.Input<String> id,

  /// Number of pending tasks
  required final pulumi.Input<int> pendingCount,

  /// Number of running tasks
  required final pulumi.Input<int> runningCount,

  /// Task set status
  required final pulumi.Input<String> status,

  /// Task definition ARN
  required final pulumi.Input<String> taskDefinition,

  /// Time when task set was last updated (RFC3339 format)
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'desiredCount': desiredCount,
      'id': id,
      'pendingCount': pendingCount,
      'runningCount': runningCount,
      'status': status,
      'taskDefinition': taskDefinition,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      desiredCount: pulumi.decodeInput(map['desiredCount'], pulumi.decodeInt),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      pendingCount: pulumi.decodeInput(map['pendingCount'], pulumi.decodeInt),
      runningCount: pulumi.decodeInput(map['runningCount'], pulumi.decodeInt),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      taskDefinition: pulumi.decodeInput(
        map['taskDefinition'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
