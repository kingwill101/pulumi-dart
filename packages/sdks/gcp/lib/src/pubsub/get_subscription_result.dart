// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_subscription_bigquery_config.dart';
import 'get_subscription_bigtable_config.dart';
import 'get_subscription_cloud_storage_config.dart';
import 'get_subscription_dead_letter_policy.dart';
import 'get_subscription_expiration_policy.dart';
import 'get_subscription_message_transform.dart';
import 'get_subscription_push_config.dart';
import 'get_subscription_retry_policy.dart';

/// Result data returned by getSubscription.
class const GetSubscriptionResult({
  final int? ackDeadlineSeconds,
  final List<GetSubscriptionBigqueryConfig>? bigqueryConfigs,
  final List<GetSubscriptionBigtableConfig>? bigtableConfigs,
  final List<GetSubscriptionCloudStorageConfig>? cloudStorageConfigs,
  final List<GetSubscriptionDeadLetterPolicy>? deadLetterPolicies,
  final String? deletionPolicy,
  final Map<String, String>? effectiveLabels,
  final bool? enableExactlyOnceDelivery,
  final bool? enableMessageOrdering,
  final List<GetSubscriptionExpirationPolicy>? expirationPolicies,
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final String? messageRetentionDuration,
  final List<GetSubscriptionMessageTransform>? messageTransforms,
  final String? name,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final List<GetSubscriptionPushConfig>? pushConfigs,
  final bool? retainAckedMessages,
  final List<GetSubscriptionRetryPolicy>? retryPolicies,
  final Map<String, String>? tags,
  final String? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ackDeadlineSeconds': ?ackDeadlineSeconds,
      'bigqueryConfigs': ?switch (bigqueryConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSubscriptionBigqueryConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'bigtableConfigs': ?switch (bigtableConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSubscriptionBigtableConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'cloudStorageConfigs': ?switch (cloudStorageConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSubscriptionCloudStorageConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deadLetterPolicies': ?switch (deadLetterPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSubscriptionDeadLetterPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'enableExactlyOnceDelivery': ?enableExactlyOnceDelivery,
      'enableMessageOrdering': ?enableMessageOrdering,
      'expirationPolicies': ?switch (expirationPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSubscriptionExpirationPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filter': ?filter,
      'id': ?id,
      'labels': ?labels,
      'messageRetentionDuration': ?messageRetentionDuration,
      'messageTransforms': ?switch (messageTransforms) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSubscriptionMessageTransform,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'pushConfigs': ?switch (pushConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSubscriptionPushConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'retainAckedMessages': ?retainAckedMessages,
      'retryPolicies': ?switch (retryPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSubscriptionRetryPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'topic': ?topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ackDeadlineSeconds: pulumi.decodeOptional(
        map['ackDeadlineSeconds'],
        pulumi.decodeInt,
      ),
      bigqueryConfigs: pulumi.decodeOptional(
        map['bigqueryConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSubscriptionBigqueryConfig.fromMap,
        ),
      ),
      bigtableConfigs: pulumi.decodeOptional(
        map['bigtableConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSubscriptionBigtableConfig.fromMap,
        ),
      ),
      cloudStorageConfigs: pulumi.decodeOptional(
        map['cloudStorageConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSubscriptionCloudStorageConfig.fromMap,
        ),
      ),
      deadLetterPolicies: pulumi.decodeOptional(
        map['deadLetterPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSubscriptionDeadLetterPolicy.fromMap,
        ),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enableExactlyOnceDelivery: pulumi.decodeOptional(
        map['enableExactlyOnceDelivery'],
        pulumi.decodeBool,
      ),
      enableMessageOrdering: pulumi.decodeOptional(
        map['enableMessageOrdering'],
        pulumi.decodeBool,
      ),
      expirationPolicies: pulumi.decodeOptional(
        map['expirationPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSubscriptionExpirationPolicy.fromMap,
        ),
      ),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      messageRetentionDuration: pulumi.decodeOptional(
        map['messageRetentionDuration'],
        pulumi.decodeString,
      ),
      messageTransforms: pulumi.decodeOptional(
        map['messageTransforms'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSubscriptionMessageTransform.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pushConfigs: pulumi.decodeOptional(
        map['pushConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetSubscriptionPushConfig.fromMap),
      ),
      retainAckedMessages: pulumi.decodeOptional(
        map['retainAckedMessages'],
        pulumi.decodeBool,
      ),
      retryPolicies: pulumi.decodeOptional(
        map['retryPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, GetSubscriptionRetryPolicy.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topic: pulumi.decodeOptional(map['topic'], pulumi.decodeString),
    );
  }
}
