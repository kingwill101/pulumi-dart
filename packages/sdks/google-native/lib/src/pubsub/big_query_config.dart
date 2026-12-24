// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for a BigQuery subscription.
class const BigQueryConfig({
  /// Optional. When true and use_topic_schema is true, any fields that are a part of the topic schema that are not part of the BigQuery table schema are dropped when writing to BigQuery. Otherwise, the schemas must be kept in sync and any messages with extra fields are not written and remain in the subscription's backlog.
  final pulumi.Input<bool?>? dropUnknownFields,

  /// Optional. The name of the table to which to write data, of the form {projectId}.{datasetId}.{tableId}
  final pulumi.Input<String?>? table,

  /// Optional. When true, use the topic's schema as the columns to write to in BigQuery, if it exists.
  final pulumi.Input<bool?>? useTopicSchema,

  /// Optional. When true, write the subscription name, message_id, publish_time, attributes, and ordering_key to additional columns in the table. The subscription name, message_id, and publish_time fields are put in their own columns while all other message properties (other than data) are written to a JSON object in the attributes column.
  final pulumi.Input<bool?>? writeMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropUnknownFields': ?dropUnknownFields,
      'table': ?table,
      'useTopicSchema': ?useTopicSchema,
      'writeMetadata': ?writeMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropUnknownFields: pulumi.decodeOptionalInput(
        map['dropUnknownFields'],
        pulumi.decodeBool,
      ),
      table: pulumi.decodeOptionalInput(map['table'], pulumi.decodeString),
      useTopicSchema: pulumi.decodeOptionalInput(
        map['useTopicSchema'],
        pulumi.decodeBool,
      ),
      writeMetadata: pulumi.decodeOptionalInput(
        map['writeMetadata'],
        pulumi.decodeBool,
      ),
    );
  }
}
