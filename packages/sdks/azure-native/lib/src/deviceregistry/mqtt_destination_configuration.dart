// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration for a MQTT destination.
class MqttDestinationConfiguration {
  /// The MQTT QoS setting. Defaults to QoS 1.
  final pulumi.Input<dynamic>? qos;

  /// When set to 'Keep', messages published to an MQTT broker will have the retain flag set. Default: 'Never'.
  final pulumi.Input<dynamic>? retain;

  /// The MQTT topic.
  final pulumi.Input<String> topic;

  /// The MQTT TTL setting.
  final pulumi.Input<double?>? ttl;

  /// Creates a new [MqttDestinationConfiguration].
  /// [qos] The MQTT QoS setting. Defaults to QoS 1.
  /// [retain] When set to 'Keep', messages published to an MQTT broker will have the retain flag set. Default: 'Never'.
  /// [topic] The MQTT topic.
  /// [ttl] The MQTT TTL setting.
  new({
    pulumi.Input<dynamic>? qos,
    pulumi.Input<dynamic>? retain,
    required this.topic,
    this.ttl,
  }) : qos = qos ?? pulumi.Input.fromValue('Qos1'),
       retain = retain ?? pulumi.Input.fromValue('Never');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'qos': ?qos,
      'retain': ?retain,
      'topic': topic,
      'ttl': ?ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      qos: pulumi.decodeOptionalInput(map['qos'], (value) => value),
      retain: pulumi.decodeOptionalInput(map['retain'], (value) => value),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeNumber),
    );
  }
}
