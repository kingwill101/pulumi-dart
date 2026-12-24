// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for a BigQuery subscription.
class const BigQueryConfigResponse({
  /// Optional. When true and use_topic_schema is true, any fields that are a part of the topic schema that are not part of the BigQuery table schema are dropped when writing to BigQuery. Otherwise, the schemas must be kept in sync and any messages with extra fields are not written and remain in the subscription's backlog.
  required final pulumi.Input<bool> dropUnknownFields,

  /// An output-only field that indicates whether or not the subscription can receive messages.
  required final pulumi.Input<String> state,

  /// Optional. The name of the table to which to write data, of the form {projectId}.{datasetId}.{tableId}
  required final pulumi.Input<String> table,

  /// Optional. When true, use the topic's schema as the columns to write to in BigQuery, if it exists.
  required final pulumi.Input<bool> useTopicSchema,

  /// Optional. When true, write the subscription name, message_id, publish_time, attributes, and ordering_key to additional columns in the table. The subscription name, message_id, and publish_time fields are put in their own columns while all other message properties (other than data) are written to a JSON object in the attributes column.
  required final pulumi.Input<bool> writeMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropUnknownFields': dropUnknownFields,
      'state': state,
      'table': table,
      'useTopicSchema': useTopicSchema,
      'writeMetadata': writeMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropUnknownFields: pulumi.decodeInput(
        map['dropUnknownFields'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
      useTopicSchema: pulumi.decodeInput(
        map['useTopicSchema'],
        pulumi.decodeBool,
      ),
      writeMetadata: pulumi.decodeInput(
        map['writeMetadata'],
        pulumi.decodeBool,
      ),
    );
  }
}
