// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kafka_to_mqtt_routes.dart';
import 'mqtt_to_kafka_routes.dart';

/// Kafka Routes properties. NOTE - Enum only one method is allowed to be passed.
class const KafkaRoutes({
  /// Kafka to Mqtt route.
  final pulumi.Input<KafkaToMqttRoutes?>? kafkaToMqtt,

  /// Mqtt to Kafka route.
  final pulumi.Input<MqttToKafkaRoutes?>? mqttToKafka,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kafkaToMqtt':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaToMqttRoutes,
            Map<String, dynamic>
          >(kafkaToMqtt, (value) => value.toMap()),
      'mqttToKafka':
          ?pulumi.Input.mapOptionalInputValue<
            MqttToKafkaRoutes,
            Map<String, dynamic>
          >(mqttToKafka, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kafkaToMqtt: pulumi.decodeOptionalObjectInput(
        map['kafkaToMqtt'],
        KafkaToMqttRoutes.fromMap,
      ),
      mqttToKafka: pulumi.decodeOptionalObjectInput(
        map['mqttToKafka'],
        MqttToKafkaRoutes.fromMap,
      ),
    );
  }
}
