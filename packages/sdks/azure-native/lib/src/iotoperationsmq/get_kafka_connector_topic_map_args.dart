// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iotoperationsmq_get_kafka_connector_topic_map_args_doc}
/// Arguments for getKafkaConnectorTopicMap.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsmq_get_kafka_connector_topic_map_args_doc}
class const GetKafkaConnectorTopicMapArgs({
  /// Name of MQ kafkaConnector resource
  required final pulumi.Input<String> kafkaConnectorName,

  /// Name of MQ resource
  required final pulumi.Input<String> mqName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of MQ kafka/topicMap resource
  required final pulumi.Input<String> topicMapName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kafkaConnectorName': kafkaConnectorName,
      'mqName': mqName,
      'resourceGroupName': resourceGroupName,
      'topicMapName': topicMapName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kafkaConnectorName: pulumi.decodeInput(
        map['kafkaConnectorName'],
        pulumi.decodeString,
      ),
      mqName: pulumi.decodeInput(map['mqName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      topicMapName: pulumi.decodeInput(
        map['topicMapName'],
        pulumi.decodeString,
      ),
    );
  }
}
