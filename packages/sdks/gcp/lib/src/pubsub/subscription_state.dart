// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_bigquery_config.dart';
import 'subscription_bigtable_config.dart';
import 'subscription_cloud_storage_config.dart';
import 'subscription_dead_letter_policy.dart';
import 'subscription_expiration_policy.dart';
import 'subscription_message_transform.dart';
import 'subscription_push_config.dart';
import 'subscription_retry_policy.dart';

/// Input properties used for looking up and filtering Subscription resources.
class const SubscriptionState({
  /// This value is the maximum time after a subscriber receives a message
  /// before the subscriber should acknowledge the message. After message
  /// delivery but before the ack deadline expires and before the message is
  /// acknowledged, it is an outstanding message and will not be delivered
  /// again during that time (on a best-effort basis).
  /// For pull subscriptions, this value is used as the initial value for
  /// the ack deadline. To override this value for a given message, call
  /// subscriptions.modifyAckDeadline with the corresponding ackId if using
  /// pull. The minimum custom deadline you can specify is 10 seconds. The
  /// maximum custom deadline you can specify is 600 seconds (10 minutes).
  /// If this parameter is 0, a default value of 10 seconds is used.
  /// For push delivery, this value is also used to set the request timeout
  /// for the call to the push endpoint.
  /// If the subscriber never acknowledges the message, the Pub/Sub system
  /// will eventually redeliver the message.
  final pulumi.Input<int?>? ackDeadlineSeconds,

  /// If delivery to BigQuery is used with this subscription, this field is used to configure it.
  /// Only one of pushConfig, bigqueryConfig, cloudStorageConfig, or bigtableConfig can be set.
  /// If none of them are set, then the subscriber will pull and ack messages using API methods.
  /// Structure is documented below.
  final pulumi.Input<SubscriptionBigqueryConfig?>? bigqueryConfig,

  /// If delivery to Bigtable is used with this subscription, this field is used to configure it.
  /// Only one of pushConfig, bigqueryConfig, cloudStorageConfig, or bigtableConfig can be set.
  /// If none of them are set, then the subscriber will pull and ack messages using API methods.
  /// Structure is documented below.
  final pulumi.Input<SubscriptionBigtableConfig?>? bigtableConfig,

  /// If delivery to Cloud Storage is used with this subscription, this field is used to configure it.
  /// Only one of pushConfig, bigqueryConfig, cloudStorageConfig, or bigtableConfig can be set.
  /// If none of them are set, then the subscriber will pull and ack messages using API methods.
  /// Structure is documented below.
  final pulumi.Input<SubscriptionCloudStorageConfig?>? cloudStorageConfig,

  /// A policy that specifies the conditions for dead lettering messages in
  /// this subscription. If deadLetterPolicy is not set, dead lettering
  /// is disabled.
  /// The Cloud Pub/Sub service account associated with this subscription's
  /// parent project (i.e.,
  /// service-{project_number}@gcp-sa-pubsub.iam.gserviceaccount.com) must have
  /// permission to Acknowledge() messages on this subscription.
  /// Structure is documented below.
  final pulumi.Input<SubscriptionDeadLetterPolicy?>? deadLetterPolicy,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// If `true`, Pub/Sub provides the following guarantees for the delivery
  /// of a message with a given value of messageId on this Subscriptions':
  /// - The message sent to a subscriber is guaranteed not to be resent before the message's acknowledgement deadline expires.
  /// - An acknowledged message will not be resent to a subscriber.
  /// Note that subscribers may still receive multiple copies of a message when `enableExactlyOnceDelivery`
  /// is true if the message was published multiple times by a publisher client. These copies are considered distinct by Pub/Sub and have distinct messageId values
  final pulumi.Input<bool?>? enableExactlyOnceDelivery,

  /// If `true`, messages published with the same orderingKey in PubsubMessage will be delivered to
  /// the subscribers in the order in which they are received by the Pub/Sub system. Otherwise, they
  /// may be delivered in any order.
  final pulumi.Input<bool?>? enableMessageOrdering,

  /// A policy that specifies the conditions for this subscription's expiration.
  /// A subscription is considered active as long as any connected subscriber
  /// is successfully consuming messages from the subscription or is issuing
  /// operations on the subscription. If expirationPolicy is not set, a default
  /// policy with ttl of 31 days will be used.  If it is set but ttl is "", the
  /// resource never expires.  The minimum allowed value for expirationPolicy.ttl
  /// is 1 day.
  /// Structure is documented below.
  final pulumi.Input<SubscriptionExpirationPolicy?>? expirationPolicy,

  /// The subscription only delivers the messages that match the filter.
  /// Pub/Sub automatically acknowledges the messages that don't match the filter. You can filter messages
  /// by their attributes. The maximum length of a filter is 256 bytes. After creating the subscription,
  /// you can't modify the filter.
  final pulumi.Input<String?>? filter,

  /// A set of key/value label pairs to assign to this Subscription.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// How long to retain unacknowledged messages in the subscription's
  /// backlog, from the moment a message is published. If
  /// retainAckedMessages is true, then this also configures the retention
  /// of acknowledged messages, and thus configures how far back in time a
  /// subscriptions.seek can be done. Defaults to 7 days. Cannot be more
  /// than 31 days (`"2678400s"`) or less than 10 minutes (`"600s"`).
  /// A duration in seconds with up to nine fractional digits, terminated
  /// by 's'. Example: `"600.5s"`.
  final pulumi.Input<String?>? messageRetentionDuration,

  /// Transforms to be applied to messages published to the topic. Transforms are applied in the
  /// order specified.
  /// Structure is documented below.
  final pulumi.Input<List<SubscriptionMessageTransform>?>? messageTransforms,

  /// Name of the subscription.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// If push delivery is used with this subscription, this field is used to
  /// configure it. An empty pushConfig signifies that the subscriber will
  /// pull and ack messages using API methods.
  /// Structure is documented below.
  final pulumi.Input<SubscriptionPushConfig?>? pushConfig,

  /// Indicates whether to retain acknowledged messages. If `true`, then
  /// messages are not expunged from the subscription's backlog, even if
  /// they are acknowledged, until they fall out of the
  /// messageRetentionDuration window.
  final pulumi.Input<bool?>? retainAckedMessages,

  /// A policy that specifies how Pub/Sub retries message delivery for this subscription.
  /// If not set, the default retry policy is applied. This generally implies that messages will be retried as soon as possible for healthy subscribers.
  /// RetryPolicy will be triggered on NACKs or acknowledgement deadline exceeded events for a given message
  /// Structure is documented below.
  final pulumi.Input<SubscriptionRetryPolicy?>? retryPolicy,

  /// Input only. Resource manager tags to be bound to the subscription. Tag
  /// keys and values have the same definition as resource manager tags. Keys
  /// must be in the format tagKeys/{tag_key_id}, and values are in the format
  /// tagValues/456. The field is ignored when empty. The field is immutable and
  /// causes resource replacement when mutated. This field is only set at create
  /// time and modifying this field after creation will trigger recreation. To
  /// apply tags to an existing resource, see the `gcp.tags.TagValue`
  /// resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A reference to a Topic resource, of the form projects/{project}/topics/{{name}}
  /// (as in the id property of a google_pubsub_topic), or just a topic name if
  /// the topic is in the same project as the subscription.
  final pulumi.Input<String?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ackDeadlineSeconds': ?ackDeadlineSeconds,
      'bigqueryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionBigqueryConfig,
            Map<String, dynamic>
          >(bigqueryConfig, (value) => value.toMap()),
      'bigtableConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionBigtableConfig,
            Map<String, dynamic>
          >(bigtableConfig, (value) => value.toMap()),
      'cloudStorageConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionCloudStorageConfig,
            Map<String, dynamic>
          >(cloudStorageConfig, (value) => value.toMap()),
      'deadLetterPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionDeadLetterPolicy,
            Map<String, dynamic>
          >(deadLetterPolicy, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'enableExactlyOnceDelivery': ?enableExactlyOnceDelivery,
      'enableMessageOrdering': ?enableMessageOrdering,
      'expirationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionExpirationPolicy,
            Map<String, dynamic>
          >(expirationPolicy, (value) => value.toMap()),
      'filter': ?filter,
      'labels': ?labels,
      'messageRetentionDuration': ?messageRetentionDuration,
      'messageTransforms':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriptionMessageTransform>,
            List<Map<String, dynamic>>
          >(
            messageTransforms,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriptionMessageTransform,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'pushConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionPushConfig,
            Map<String, dynamic>
          >(pushConfig, (value) => value.toMap()),
      'retainAckedMessages': ?retainAckedMessages,
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionRetryPolicy,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
      'tags': ?tags,
      'topic': ?topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ackDeadlineSeconds: pulumi.decodeOptionalInput(
        map['ackDeadlineSeconds'],
        pulumi.decodeInt,
      ),
      bigqueryConfig: pulumi.decodeOptionalObjectInput(
        map['bigqueryConfig'],
        SubscriptionBigqueryConfig.fromMap,
      ),
      bigtableConfig: pulumi.decodeOptionalObjectInput(
        map['bigtableConfig'],
        SubscriptionBigtableConfig.fromMap,
      ),
      cloudStorageConfig: pulumi.decodeOptionalObjectInput(
        map['cloudStorageConfig'],
        SubscriptionCloudStorageConfig.fromMap,
      ),
      deadLetterPolicy: pulumi.decodeOptionalObjectInput(
        map['deadLetterPolicy'],
        SubscriptionDeadLetterPolicy.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enableExactlyOnceDelivery: pulumi.decodeOptionalInput(
        map['enableExactlyOnceDelivery'],
        pulumi.decodeBool,
      ),
      enableMessageOrdering: pulumi.decodeOptionalInput(
        map['enableMessageOrdering'],
        pulumi.decodeBool,
      ),
      expirationPolicy: pulumi.decodeOptionalObjectInput(
        map['expirationPolicy'],
        SubscriptionExpirationPolicy.fromMap,
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      messageRetentionDuration: pulumi.decodeOptionalInput(
        map['messageRetentionDuration'],
        pulumi.decodeString,
      ),
      messageTransforms: pulumi.decodeOptionalInput(
        map['messageTransforms'],
        (value) => pulumi.decodeObjectList(
          value,
          SubscriptionMessageTransform.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pushConfig: pulumi.decodeOptionalObjectInput(
        map['pushConfig'],
        SubscriptionPushConfig.fromMap,
      ),
      retainAckedMessages: pulumi.decodeOptionalInput(
        map['retainAckedMessages'],
        pulumi.decodeBool,
      ),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        SubscriptionRetryPolicy.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topic: pulumi.decodeOptionalInput(map['topic'], pulumi.decodeString),
    );
  }
}
