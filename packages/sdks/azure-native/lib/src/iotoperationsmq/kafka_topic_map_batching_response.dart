// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Kafka TopicMap Batching properties
class KafkaTopicMapBatchingResponse {
  /// The setting to enable or disable batching.
  final pulumi.Input<bool?>? enabled;

  /// The latency of message batching.
  final pulumi.Input<int?>? latencyMs;

  /// The maximum bytes to send in a batch.
  final pulumi.Input<double?>? maxBytes;

  /// The maximum messages to send in a batch.
  final pulumi.Input<double?>? maxMessages;

  /// Creates a new [KafkaTopicMapBatchingResponse].
  /// [enabled] The setting to enable or disable batching.
  /// [latencyMs] The latency of message batching.
  /// [maxBytes] The maximum bytes to send in a batch.
  /// [maxMessages] The maximum messages to send in a batch.
  new({
    pulumi.Input<bool?>? enabled,
    pulumi.Input<int?>? latencyMs,
    pulumi.Input<double?>? maxBytes,
    pulumi.Input<double?>? maxMessages,
  }) : enabled = enabled ?? pulumi.Input.fromValue(false),
       latencyMs = latencyMs ?? pulumi.Input.fromValue(5),
       maxBytes = maxBytes ?? pulumi.Input.fromValue(1e+06),
       maxMessages = maxMessages ?? pulumi.Input.fromValue(100000);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'latencyMs': ?latencyMs,
      'maxBytes': ?maxBytes,
      'maxMessages': ?maxMessages,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      latencyMs: pulumi.decodeOptionalInput(map['latencyMs'], pulumi.decodeInt),
      maxBytes: pulumi.decodeOptionalInput(
        map['maxBytes'],
        pulumi.decodeNumber,
      ),
      maxMessages: pulumi.decodeOptionalInput(
        map['maxMessages'],
        pulumi.decodeNumber,
      ),
    );
  }
}
