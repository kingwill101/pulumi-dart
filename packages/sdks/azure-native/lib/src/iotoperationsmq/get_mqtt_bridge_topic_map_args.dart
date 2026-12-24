// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iotoperationsmq_get_mqtt_bridge_topic_map_args_doc}
/// Arguments for getMqttBridgeTopicMap.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsmq_get_mqtt_bridge_topic_map_args_doc}
class const GetMqttBridgeTopicMapArgs({
  /// Name of MQ resource
  required final pulumi.Input<String> mqName,

  /// Name of MQ mqttBridgeConnector resource
  required final pulumi.Input<String> mqttBridgeConnectorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of MQ mqttBridgeTopicMap resource
  required final pulumi.Input<String> topicMapName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mqName': mqName,
      'mqttBridgeConnectorName': mqttBridgeConnectorName,
      'resourceGroupName': resourceGroupName,
      'topicMapName': topicMapName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mqName: pulumi.decodeInput(map['mqName'], pulumi.decodeString),
      mqttBridgeConnectorName: pulumi.decodeInput(
        map['mqttBridgeConnectorName'],
        pulumi.decodeString,
      ),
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
