// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetQueuesResultSettings({
  /// Number of seconds to delay delivery of all messages to consumers.
  required final pulumi.Input<double> deliveryDelay,

  /// Indicates if message delivery to consumers is currently paused.
  required final pulumi.Input<bool> deliveryPaused,

  /// Number of seconds after which an unconsumed message will be delayed.
  required final pulumi.Input<double> messageRetentionPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryDelay': deliveryDelay,
      'deliveryPaused': deliveryPaused,
      'messageRetentionPeriod': messageRetentionPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryDelay: pulumi.decodeInput(
        map['deliveryDelay'],
        pulumi.decodeNumber,
      ),
      deliveryPaused: pulumi.decodeInput(
        map['deliveryPaused'],
        pulumi.decodeBool,
      ),
      messageRetentionPeriod: pulumi.decodeInput(
        map['messageRetentionPeriod'],
        pulumi.decodeNumber,
      ),
    );
  }
}
