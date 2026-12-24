// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListingSubscriptionDestinationPubsubSubscriptionPubsubSubscriptionBigqueryConfig({
  /// When true and `useTopicSchema` is true, any fields that are a part of the topic schema that are
  /// not part of the BigQuery table schema are dropped when writing to BigQuery. Otherwise, the schemas
  /// must be kept in sync and any messages with extra fields are not written and remain in the
  /// subscription's backlog.
  final pulumi.Input<bool?>? dropUnknownFields,

  /// The service account to use to write to BigQuery. The subscription creator or updater that
  /// specifies this field must have `iam.serviceAccounts.actAs` permission on the service account.
  /// If not specified, the Pub/Sub service agent,
  /// service-{project_number}@gcp-sa-pubsub.iam.gserviceaccount.com, is used.
  final pulumi.Input<String?>? serviceAccountEmail,

  /// The name of the table to which to write data, of the form
  /// {projectId}.{datasetId}.{tableId}
  final pulumi.Input<String?>? table,

  /// When true, use the BigQuery table's schema as the columns to write to in BigQuery.
  /// `useTableSchema` and `useTopicSchema` cannot be enabled at the same time.
  final pulumi.Input<bool?>? useTableSchema,

  /// When true, use the topic's schema as the columns to write to in BigQuery,
  /// if it exists. `useTopicSchema` and `useTableSchema` cannot be enabled at the same time.
  final pulumi.Input<bool?>? useTopicSchema,

  /// When true, write the subscription name, message_id, publish_time, attributes, and orderingKey
  /// to additional columns in the table. The subscription name, message_id, and publishTime fields
  /// are put in their own columns while all other message properties (other than data) are written
  /// to a JSON object in the attributes column.
  final pulumi.Input<bool?>? writeMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropUnknownFields': ?dropUnknownFields,
      'serviceAccountEmail': ?serviceAccountEmail,
      'table': ?table,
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
      table: pulumi.decodeOptionalInput(map['table'], pulumi.decodeString),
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
