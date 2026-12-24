// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SubscriptionBigqueryConfig({
  /// When true and useTopicSchema or useTableSchema is true, any fields that are a part of the topic schema or message schema that
  /// are not part of the BigQuery table schema are dropped when writing to BigQuery. Otherwise, the schemas must be kept in sync
  /// and any messages with extra fields are not written and remain in the subscription's backlog.
  final pulumi.Input<bool?>? dropUnknownFields,

  /// The service account to use to write to BigQuery. If not specified, the Pub/Sub
  /// [service agent](https://cloud.google.com/iam/docs/service-agents),
  /// service-{project_number}@gcp-sa-pubsub.iam.gserviceaccount.com, is used.
  final pulumi.Input<String?>? serviceAccountEmail,

  /// The name of the table to which to write data, of the form {projectId}.{datasetId}.{tableId}
  required final pulumi.Input<String> table,

  /// When true, use the BigQuery table's schema as the columns to write to in BigQuery. Messages
  /// must be published in JSON format. Only one of useTopicSchema and useTableSchema can be set.
  final pulumi.Input<bool?>? useTableSchema,

  /// When true, use the topic's schema as the columns to write to in BigQuery, if it exists.
  /// Only one of useTopicSchema and useTableSchema can be set.
  final pulumi.Input<bool?>? useTopicSchema,

  /// When true, write the subscription name, messageId, publishTime, attributes, and orderingKey to additional columns in the table.
  /// The subscription name, messageId, and publishTime fields are put in their own columns while all other message properties (other than data) are written to a JSON object in the attributes column.
  final pulumi.Input<bool?>? writeMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropUnknownFields': ?dropUnknownFields,
      'serviceAccountEmail': ?serviceAccountEmail,
      'table': table,
      'useTableSchema': ?useTableSchema,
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
      serviceAccountEmail: pulumi.decodeOptionalInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
      useTableSchema: pulumi.decodeOptionalInput(
        map['useTableSchema'],
        pulumi.decodeBool,
      ),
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
