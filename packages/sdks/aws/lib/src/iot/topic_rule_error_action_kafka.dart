// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'topic_rule_error_action_kafka_header.dart';

class const TopicRuleErrorActionKafka({
  /// Properties of the Apache Kafka producer client. For more info, see the [AWS documentation](https://docs.aws.amazon.com/iot/latest/developerguide/apache-kafka-rule-action.html).
  required final pulumi.Input<Map<String, String>> clientProperties,

  /// The ARN of Kafka action's VPC `aws.iot.TopicRuleDestination`.
  required final pulumi.Input<String> destinationArn,

  /// The list of Kafka headers that you specify. Nested arguments below.
  final pulumi.Input<List<TopicRuleErrorActionKafkaHeader>?>? headers,

  /// The Kafka message key.
  final pulumi.Input<String?>? key,

  /// The Kafka message partition.
  final pulumi.Input<String?>? partition,

  /// The Kafka topic for messages to be sent to the Kafka broker.
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientProperties': clientProperties,
      'destinationArn': destinationArn,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleErrorActionKafkaHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  TopicRuleErrorActionKafkaHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'key': ?key,
      'partition': ?partition,
      'topic': topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientProperties: pulumi.decodeInput(
        map['clientProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      destinationArn: pulumi.decodeInput(
        map['destinationArn'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          TopicRuleErrorActionKafkaHeader.fromMap,
        ),
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      partition: pulumi.decodeOptionalInput(
        map['partition'],
        pulumi.decodeString,
      ),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
