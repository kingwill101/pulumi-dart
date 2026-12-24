// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration for a MQTT destination.
class MqttDestinationConfigurationResponse {
  /// The MQTT QoS setting. Defaults to QoS 1.
  final pulumi.Input<String?>? qos;

  /// When set to 'Keep', messages published to an MQTT broker will have the retain flag set. Default: 'Never'.
  final pulumi.Input<String?>? retain;

  /// The MQTT topic.
  final pulumi.Input<String> topic;

  /// The MQTT TTL setting.
  final pulumi.Input<double?>? ttl;

  /// Creates a new [MqttDestinationConfigurationResponse].
  /// [qos] The MQTT QoS setting. Defaults to QoS 1.
  /// [retain] When set to 'Keep', messages published to an MQTT broker will have the retain flag set. Default: 'Never'.
  /// [topic] The MQTT topic.
  /// [ttl] The MQTT TTL setting.
  new({
    pulumi.Input<String?>? qos,
    pulumi.Input<String?>? retain,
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
      qos: pulumi.decodeOptionalInput(map['qos'], pulumi.decodeString),
      retain: pulumi.decodeOptionalInput(map['retain'], pulumi.decodeString),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeNumber),
    );
  }
}
