// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'topic_rule_error_action_timestream_dimension.dart';
import 'topic_rule_error_action_timestream_timestamp.dart';

class const TopicRuleErrorActionTimestream({
  /// The name of an Amazon Timestream database.
  required final pulumi.Input<String> databaseName,

  /// Configuration blocks with metadata attributes of the time series that are written in each measure record. Nested arguments below.
  required final pulumi.Input<List<TopicRuleErrorActionTimestreamDimension>>
  dimensions,

  /// The ARN of the role that grants permission to write to the Amazon Timestream database table.
  required final pulumi.Input<String> roleArn,

  /// The name of the database table into which to write the measure records.
  required final pulumi.Input<String> tableName,

  /// Configuration block specifying an application-defined value to replace the default value assigned to the Timestream record's timestamp in the time column. Nested arguments below.
  final pulumi.Input<TopicRuleErrorActionTimestreamTimestamp?>? timestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'dimensions':
          pulumi.Input.mapInputValue<
            List<TopicRuleErrorActionTimestreamDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  TopicRuleErrorActionTimestreamDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'roleArn': roleArn,
      'tableName': tableName,
      'timestamp':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionTimestreamTimestamp,
            Map<String, dynamic>
          >(timestamp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          TopicRuleErrorActionTimestreamDimension.fromMap,
        ),
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
      timestamp: pulumi.decodeOptionalObjectInput(
        map['timestamp'],
        TopicRuleErrorActionTimestreamTimestamp.fromMap,
      ),
    );
  }
}
