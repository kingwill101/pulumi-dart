// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getReplicationTask.
class const GetReplicationTaskResult({
  /// (Conflicts with `cdcStartTime`) Indicates when you want a change data capture (CDC) operation to start. The value can be in date, checkpoint, or LSN/SCN format depending on the source engine. For more information, see [Determining a CDC native start point](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Task.CDC.html#CHAP_Task.CDC.StartPoint.Native).
  final String? cdcStartPosition,

  /// (Conflicts with `cdcStartPosition`) The Unix timestamp integer for the start of the Change Data Capture (CDC) operation.
  final String? cdcStartTime,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The migration type. Can be one of `full-load | cdc | full-load-and-cdc`.
  final String? migrationType,
  final String? region,

  /// ARN of the replication instance.
  final String? replicationInstanceArn,

  /// ARN for the replication task.
  final String? replicationTaskArn,
  final String? replicationTaskId,

  /// An escaped JSON string that contains the task settings. For a complete list of task settings, see [Task Settings for AWS Database Migration Service Tasks](http://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.CustomizingTasks.TaskSettings.html).
  final String? replicationTaskSettings,

  /// ARN string that uniquely identifies the source endpoint.
  final String? sourceEndpointArn,

  /// Whether to run or stop the replication task.
  final bool? startReplicationTask,

  /// Replication Task status.
  final String? status,

  /// An escaped JSON string that contains the table mappings. For information on table mapping see [Using Table Mapping with an AWS Database Migration Service Task to Select and Filter Data](http://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.CustomizingTasks.TableMapping.html)
  final String? tableMappings,
  final Map<String, String>? tags,

  /// ARN string that uniquely identifies the target endpoint.
  final String? targetEndpointArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdcStartPosition': ?cdcStartPosition,
      'cdcStartTime': ?cdcStartTime,
      'id': ?id,
      'migrationType': ?migrationType,
      'region': ?region,
      'replicationInstanceArn': ?replicationInstanceArn,
      'replicationTaskArn': ?replicationTaskArn,
      'replicationTaskId': ?replicationTaskId,
      'replicationTaskSettings': ?replicationTaskSettings,
      'sourceEndpointArn': ?sourceEndpointArn,
      'startReplicationTask': ?startReplicationTask,
      'status': ?status,
      'tableMappings': ?tableMappings,
      'tags': ?tags,
      'targetEndpointArn': ?targetEndpointArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdcStartPosition: pulumi.decodeOptional(
        map['cdcStartPosition'],
        pulumi.decodeString,
      ),
      cdcStartTime: pulumi.decodeOptional(
        map['cdcStartTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      migrationType: pulumi.decodeOptional(
        map['migrationType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      replicationInstanceArn: pulumi.decodeOptional(
        map['replicationInstanceArn'],
        pulumi.decodeString,
      ),
      replicationTaskArn: pulumi.decodeOptional(
        map['replicationTaskArn'],
        pulumi.decodeString,
      ),
      replicationTaskId: pulumi.decodeOptional(
        map['replicationTaskId'],
        pulumi.decodeString,
      ),
      replicationTaskSettings: pulumi.decodeOptional(
        map['replicationTaskSettings'],
        pulumi.decodeString,
      ),
      sourceEndpointArn: pulumi.decodeOptional(
        map['sourceEndpointArn'],
        pulumi.decodeString,
      ),
      startReplicationTask: pulumi.decodeOptional(
        map['startReplicationTask'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tableMappings: pulumi.decodeOptional(
        map['tableMappings'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetEndpointArn: pulumi.decodeOptional(
        map['targetEndpointArn'],
        pulumi.decodeString,
      ),
    );
  }
}
