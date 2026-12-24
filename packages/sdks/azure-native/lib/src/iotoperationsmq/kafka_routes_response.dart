// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kafka_to_mqtt_routes_response.dart';
import 'mqtt_to_kafka_routes_response.dart';

/// Kafka Routes properties. NOTE - Enum only one method is allowed to be passed.
class const KafkaRoutesResponse({
  /// Kafka to Mqtt route.
  final pulumi.Input<KafkaToMqttRoutesResponse?>? kafkaToMqtt,

  /// Mqtt to Kafka route.
  final pulumi.Input<MqttToKafkaRoutesResponse?>? mqttToKafka,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kafkaToMqtt':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaToMqttRoutesResponse,
            Map<String, dynamic>
          >(kafkaToMqtt, (value) => value.toMap()),
      'mqttToKafka':
          ?pulumi.Input.mapOptionalInputValue<
            MqttToKafkaRoutesResponse,
            Map<String, dynamic>
          >(mqttToKafka, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kafkaToMqtt: pulumi.decodeOptionalObjectInput(
        map['kafkaToMqtt'],
        KafkaToMqttRoutesResponse.fromMap,
      ),
      mqttToKafka: pulumi.decodeOptionalObjectInput(
        map['mqttToKafka'],
        MqttToKafkaRoutesResponse.fromMap,
      ),
    );
  }
}
