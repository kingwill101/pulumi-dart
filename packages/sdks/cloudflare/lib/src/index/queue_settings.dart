// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QueueSettings({
  /// Number of seconds to delay delivery of all messages to consumers.
  final pulumi.Input<double?>? deliveryDelay,

  /// Indicates if message delivery to consumers is currently paused.
  final pulumi.Input<bool?>? deliveryPaused,

  /// Number of seconds after which an unconsumed message will be delayed.
  final pulumi.Input<double?>? messageRetentionPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryDelay': ?deliveryDelay,
      'deliveryPaused': ?deliveryPaused,
      'messageRetentionPeriod': ?messageRetentionPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryDelay: pulumi.decodeOptionalInput(
        map['deliveryDelay'],
        pulumi.decodeNumber,
      ),
      deliveryPaused: pulumi.decodeOptionalInput(
        map['deliveryPaused'],
        pulumi.decodeBool,
      ),
      messageRetentionPeriod: pulumi.decodeOptionalInput(
        map['messageRetentionPeriod'],
        pulumi.decodeNumber,
      ),
    );
  }
}
