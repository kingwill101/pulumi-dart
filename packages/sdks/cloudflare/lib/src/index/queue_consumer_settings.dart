// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'queue_consumer_settings_email.dart';
import 'queue_consumer_settings_pagerduty.dart';
import 'queue_consumer_settings_webhook.dart';

class const QueueConsumerSettings({
  /// The maximum number of messages to include in a batch.
  final pulumi.Input<double?>? batchSize,
  final pulumi.Input<List<QueueConsumerSettingsEmail>?>? emails,

  /// Maximum number of concurrent consumers that may consume from this Queue. Set to `null` to automatically opt in to the platform's maximum (recommended).
  final pulumi.Input<double?>? maxConcurrency,

  /// The maximum number of retries
  final pulumi.Input<double?>? maxRetries,

  /// The number of milliseconds to wait for a batch to fill up before attempting to deliver it
  final pulumi.Input<double?>? maxWaitTimeMs,

  /// PagerDuty notification destinations.
  final pulumi.Input<List<QueueConsumerSettingsPagerduty>?>? pagerduties,

  /// The number of seconds to delay before making the message available for another attempt.
  final pulumi.Input<double?>? retryDelay,

  /// The number of milliseconds that a message is exclusively leased. After the timeout, the message becomes available for another attempt.
  final pulumi.Input<double?>? visibilityTimeoutMs,

  /// Webhook notification destinations.
  final pulumi.Input<List<QueueConsumerSettingsWebhook>?>? webhooks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchSize': ?batchSize,
      'emails':
          ?pulumi.Input.mapOptionalInputValue<
            List<QueueConsumerSettingsEmail>,
            List<Map<String, dynamic>>
          >(
            emails,
            (value) =>
                pulumi.Input.encodeList<
                  QueueConsumerSettingsEmail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxConcurrency': ?maxConcurrency,
      'maxRetries': ?maxRetries,
      'maxWaitTimeMs': ?maxWaitTimeMs,
      'pagerduties':
          ?pulumi.Input.mapOptionalInputValue<
            List<QueueConsumerSettingsPagerduty>,
            List<Map<String, dynamic>>
          >(
            pagerduties,
            (value) =>
                pulumi.Input.encodeList<
                  QueueConsumerSettingsPagerduty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'retryDelay': ?retryDelay,
      'visibilityTimeoutMs': ?visibilityTimeoutMs,
      'webhooks':
          ?pulumi.Input.mapOptionalInputValue<
            List<QueueConsumerSettingsWebhook>,
            List<Map<String, dynamic>>
          >(
            webhooks,
            (value) =>
                pulumi.Input.encodeList<
                  QueueConsumerSettingsWebhook,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchSize: pulumi.decodeOptionalInput(
        map['batchSize'],
        pulumi.decodeNumber,
      ),
      emails: pulumi.decodeOptionalInput(
        map['emails'],
        (value) =>
            pulumi.decodeObjectList(value, QueueConsumerSettingsEmail.fromMap),
      ),
      maxConcurrency: pulumi.decodeOptionalInput(
        map['maxConcurrency'],
        pulumi.decodeNumber,
      ),
      maxRetries: pulumi.decodeOptionalInput(
        map['maxRetries'],
        pulumi.decodeNumber,
      ),
      maxWaitTimeMs: pulumi.decodeOptionalInput(
        map['maxWaitTimeMs'],
        pulumi.decodeNumber,
      ),
      pagerduties: pulumi.decodeOptionalInput(
        map['pagerduties'],
        (value) => pulumi.decodeObjectList(
          value,
          QueueConsumerSettingsPagerduty.fromMap,
        ),
      ),
      retryDelay: pulumi.decodeOptionalInput(
        map['retryDelay'],
        pulumi.decodeNumber,
      ),
      visibilityTimeoutMs: pulumi.decodeOptionalInput(
        map['visibilityTimeoutMs'],
        pulumi.decodeNumber,
      ),
      webhooks: pulumi.decodeOptionalInput(
        map['webhooks'],
        (value) => pulumi.decodeObjectList(
          value,
          QueueConsumerSettingsWebhook.fromMap,
        ),
      ),
    );
  }
}
