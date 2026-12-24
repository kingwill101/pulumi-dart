// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Kafka endpoint Batching properties
class DataflowEndpointKafkaBatchingResponse {
  /// Batching latency in milliseconds.
  final pulumi.Input<int?>? latencyMs;

  /// Maximum number of bytes in a batch.
  final pulumi.Input<int?>? maxBytes;

  /// Maximum number of messages in a batch.
  final pulumi.Input<int?>? maxMessages;

  /// Mode for batching.
  final pulumi.Input<String?>? mode;

  /// Creates a new [DataflowEndpointKafkaBatchingResponse].
  /// [latencyMs] Batching latency in milliseconds.
  /// [maxBytes] Maximum number of bytes in a batch.
  /// [maxMessages] Maximum number of messages in a batch.
  /// [mode] Mode for batching.
  new({
    pulumi.Input<int?>? latencyMs,
    pulumi.Input<int?>? maxBytes,
    pulumi.Input<int?>? maxMessages,
    pulumi.Input<String?>? mode,
  }) : latencyMs = latencyMs ?? pulumi.Input.fromValue(5),
       maxBytes = maxBytes ?? pulumi.Input.fromValue(1000000),
       maxMessages = maxMessages ?? pulumi.Input.fromValue(100000),
       mode = mode ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'latencyMs': ?latencyMs,
      'maxBytes': ?maxBytes,
      'maxMessages': ?maxMessages,
      'mode': ?mode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latencyMs: pulumi.decodeOptionalInput(map['latencyMs'], pulumi.decodeInt),
      maxBytes: pulumi.decodeOptionalInput(map['maxBytes'], pulumi.decodeInt),
      maxMessages: pulumi.decodeOptionalInput(
        map['maxMessages'],
        pulumi.decodeInt,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
    );
  }
}
