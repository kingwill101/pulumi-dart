// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ReplicationTask resources.
class const ReplicationTaskState({
  /// Indicates when you want a change data capture (CDC) operation to start. The value can be a RFC3339 formatted date, a checkpoint, or a LSN/SCN format depending on the source engine. For more information see [Determining a CDC native start point](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Task.CDC.html#CHAP_Task.CDC.StartPoint.Native).
  final pulumi.Input<String?>? cdcStartPosition,

  /// RFC3339 formatted date string or UNIX timestamp for the start of the Change Data Capture (CDC) operation.
  final pulumi.Input<String?>? cdcStartTime,

  /// Migration type. Can be one of `full-load | cdc | full-load-and-cdc`.
  final pulumi.Input<String?>? migrationType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the replication instance.
  final pulumi.Input<String?>? replicationInstanceArn,

  /// ARN for the replication task.
  final pulumi.Input<String?>? replicationTaskArn,

  /// Replication task identifier which must contain from 1 to 255 alphanumeric characters or hyphens, first character must be a letter, cannot end with a hyphen, and cannot contain two consecutive hyphens.
  final pulumi.Input<String?>? replicationTaskId,

  /// Escaped JSON string that contains the task settings. For a complete list of task settings, see [Task Settings for AWS Database Migration Service Tasks](http://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.CustomizingTasks.TaskSettings.html). Note that `Logging.CloudWatchLogGroup` and `Logging.CloudWatchLogStream` are read only and should not be defined, even as `null`, in the configuration since AWS provides a value for these settings.
  final pulumi.Input<String?>? replicationTaskSettings,

  /// A friendly name for the resource identifier at the end of the EndpointArn response parameter that is returned in the created Endpoint object.
  final pulumi.Input<String?>? resourceIdentifier,

  /// ARN that uniquely identifies the source endpoint.
  final pulumi.Input<String?>? sourceEndpointArn,

  /// Whether to run or stop the replication task.
  final pulumi.Input<bool?>? startReplicationTask,

  /// Replication Task status.
  final pulumi.Input<String?>? status,

  /// Escaped JSON string that contains the table mappings. For information on table mapping see [Using Table Mapping with an AWS Database Migration Service Task to Select and Filter Data](http://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.CustomizingTasks.TableMapping.html)
  final pulumi.Input<String?>? tableMappings,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ARN that uniquely identifies the target endpoint.
  final pulumi.Input<String?>? targetEndpointArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdcStartPosition': ?cdcStartPosition,
      'cdcStartTime': ?cdcStartTime,
      'migrationType': ?migrationType,
      'region': ?region,
      'replicationInstanceArn': ?replicationInstanceArn,
      'replicationTaskArn': ?replicationTaskArn,
      'replicationTaskId': ?replicationTaskId,
      'replicationTaskSettings': ?replicationTaskSettings,
      'resourceIdentifier': ?resourceIdentifier,
      'sourceEndpointArn': ?sourceEndpointArn,
      'startReplicationTask': ?startReplicationTask,
      'status': ?status,
      'tableMappings': ?tableMappings,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetEndpointArn': ?targetEndpointArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdcStartPosition: pulumi.decodeOptionalInput(
        map['cdcStartPosition'],
        pulumi.decodeString,
      ),
      cdcStartTime: pulumi.decodeOptionalInput(
        map['cdcStartTime'],
        pulumi.decodeString,
      ),
      migrationType: pulumi.decodeOptionalInput(
        map['migrationType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationInstanceArn: pulumi.decodeOptionalInput(
        map['replicationInstanceArn'],
        pulumi.decodeString,
      ),
      replicationTaskArn: pulumi.decodeOptionalInput(
        map['replicationTaskArn'],
        pulumi.decodeString,
      ),
      replicationTaskId: pulumi.decodeOptionalInput(
        map['replicationTaskId'],
        pulumi.decodeString,
      ),
      replicationTaskSettings: pulumi.decodeOptionalInput(
        map['replicationTaskSettings'],
        pulumi.decodeString,
      ),
      resourceIdentifier: pulumi.decodeOptionalInput(
        map['resourceIdentifier'],
        pulumi.decodeString,
      ),
      sourceEndpointArn: pulumi.decodeOptionalInput(
        map['sourceEndpointArn'],
        pulumi.decodeString,
      ),
      startReplicationTask: pulumi.decodeOptionalInput(
        map['startReplicationTask'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tableMappings: pulumi.decodeOptionalInput(
        map['tableMappings'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetEndpointArn: pulumi.decodeOptionalInput(
        map['targetEndpointArn'],
        pulumi.decodeString,
      ),
    );
  }
}
