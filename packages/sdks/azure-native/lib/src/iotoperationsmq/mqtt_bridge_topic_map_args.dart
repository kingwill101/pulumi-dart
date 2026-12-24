// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_property.dart';
import 'mqtt_bridge_routes.dart';

/// {@template pulumi_iotoperationsmq_mqtt_bridge_topic_map_args_doc}
/// The set of arguments for MqttBridgeTopicMap.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsmq_mqtt_bridge_topic_map_args_doc}
class const MqttBridgeTopicMapArgs({
  /// Extended Location
  required final pulumi.Input<ExtendedLocationProperty> extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of MQ resource
  required final pulumi.Input<String> mqName,

  /// Name of MQ mqttBridgeConnector resource
  required final pulumi.Input<String> mqttBridgeConnectorName,

  /// The MqttBridgeConnector CRD it refers to.
  required final pulumi.Input<String> mqttBridgeConnectorRef,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The route details for MqttBridge connector.
  final pulumi.Input<List<MqttBridgeRoutes>?>? routes,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name of MQ mqttBridgeTopicMap resource
  final pulumi.Input<String?>? topicMapName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocation':
          pulumi.Input.mapInputValue<
            ExtendedLocationProperty,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'location': ?location,
      'mqName': mqName,
      'mqttBridgeConnectorName': mqttBridgeConnectorName,
      'mqttBridgeConnectorRef': mqttBridgeConnectorRef,
      'resourceGroupName': resourceGroupName,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<MqttBridgeRoutes>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<MqttBridgeRoutes, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
      'topicMapName': ?topicMapName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocationProperty.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mqName: pulumi.decodeInput(map['mqName'], pulumi.decodeString),
      mqttBridgeConnectorName: pulumi.decodeInput(
        map['mqttBridgeConnectorName'],
        pulumi.decodeString,
      ),
      mqttBridgeConnectorRef: pulumi.decodeInput(
        map['mqttBridgeConnectorRef'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, MqttBridgeRoutes.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topicMapName: pulumi.decodeOptionalInput(
        map['topicMapName'],
        pulumi.decodeString,
      ),
    );
  }
}
