// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Kafka to Mqtt route properties
class KafkaToMqttRoutesResponse {
  /// The consumer group id to use.
  final pulumi.Input<String?>? consumerGroupId;

  /// The kafka topic to pull from.
  final pulumi.Input<String> kafkaTopic;

  /// The mqtt topic to publish to.
  final pulumi.Input<String> mqttTopic;

  /// The name of the route.
  final pulumi.Input<String> name;

  /// The qos to use for mqtt.
  final pulumi.Input<int?>? qos;

  /// Creates a new [KafkaToMqttRoutesResponse].
  /// [consumerGroupId] The consumer group id to use.
  /// [kafkaTopic] The kafka topic to pull from.
  /// [mqttTopic] The mqtt topic to publish to.
  /// [name] The name of the route.
  /// [qos] The qos to use for mqtt.
  new({
    this.consumerGroupId,
    required this.kafkaTopic,
    required this.mqttTopic,
    required this.name,
    pulumi.Input<int?>? qos,
  }) : qos = qos ?? pulumi.Input.fromValue(1);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerGroupId': ?consumerGroupId,
      'kafkaTopic': kafkaTopic,
      'mqttTopic': mqttTopic,
      'name': name,
      'qos': ?qos,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerGroupId: pulumi.decodeOptionalInput(
        map['consumerGroupId'],
        pulumi.decodeString,
      ),
      kafkaTopic: pulumi.decodeInput(map['kafkaTopic'], pulumi.decodeString),
      mqttTopic: pulumi.decodeInput(map['mqttTopic'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      qos: pulumi.decodeOptionalInput(map['qos'], pulumi.decodeInt),
    );
  }
}
