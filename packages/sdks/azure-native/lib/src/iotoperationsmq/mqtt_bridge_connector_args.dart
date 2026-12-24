// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_image.dart';
import 'extended_location_property.dart';
import 'local_broker_connection_spec.dart';
import 'mqtt_bridge_remote_broker_connection_spec.dart';
import 'node_tolerations.dart';

/// {@template pulumi_iotoperationsmq_mqtt_bridge_connector_args_doc}
/// The set of arguments for MqttBridgeConnector.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsmq_mqtt_bridge_connector_args_doc}
class const MqttBridgeConnectorArgs({
  /// The number of instances to deploy for a bridge rollout.
  final pulumi.Input<int?>? bridgeInstances,

  /// The client id prefix of the dynamically generated client ids.
  final pulumi.Input<String?>? clientIdPrefix,

  /// Extended Location
  required final pulumi.Input<ExtendedLocationProperty> extendedLocation,

  /// The details of MqttBridge Docker Image.
  required final pulumi.Input<ContainerImage> image,

  /// The details for connecting with Local Broker.
  final pulumi.Input<LocalBrokerConnectionSpec?>? localBrokerConnection,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The log level of the Bridge Connector instances.
  final pulumi.Input<String?>? logLevel,

  /// Name of MQ resource
  required final pulumi.Input<String> mqName,

  /// Name of MQ mqttBridgeConnector resource
  final pulumi.Input<String?>? mqttBridgeConnectorName,

  /// The Node Tolerations for the Bridge Connector pods.
  final pulumi.Input<NodeTolerations?>? nodeTolerations,

  /// The protocol to use for connecting with Brokers.
  required final pulumi.Input<dynamic> protocol,

  /// The details for connecting with Remote Broker.
  required final pulumi.Input<MqttBridgeRemoteBrokerConnectionSpec>
  remoteBrokerConnection,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bridgeInstances': ?bridgeInstances,
      'clientIdPrefix': ?clientIdPrefix,
      'extendedLocation':
          pulumi.Input.mapInputValue<
            ExtendedLocationProperty,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'image': pulumi.Input.mapInputValue<ContainerImage, Map<String, dynamic>>(
        image,
        (value) => value.toMap(),
      ),
      'localBrokerConnection':
          ?pulumi.Input.mapOptionalInputValue<
            LocalBrokerConnectionSpec,
            Map<String, dynamic>
          >(localBrokerConnection, (value) => value.toMap()),
      'location': ?location,
      'logLevel': ?logLevel,
      'mqName': mqName,
      'mqttBridgeConnectorName': ?mqttBridgeConnectorName,
      'nodeTolerations':
          ?pulumi.Input.mapOptionalInputValue<
            NodeTolerations,
            Map<String, dynamic>
          >(nodeTolerations, (value) => value.toMap()),
      'protocol': protocol,
      'remoteBrokerConnection':
          pulumi.Input.mapInputValue<
            MqttBridgeRemoteBrokerConnectionSpec,
            Map<String, dynamic>
          >(remoteBrokerConnection, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bridgeInstances: pulumi.decodeOptionalInput(
        map['bridgeInstances'],
        pulumi.decodeInt,
      ),
      clientIdPrefix: pulumi.decodeOptionalInput(
        map['clientIdPrefix'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocationProperty.fromMap,
      ),
      image: pulumi.decodeObjectInput(map['image'], ContainerImage.fromMap),
      localBrokerConnection: pulumi.decodeOptionalObjectInput(
        map['localBrokerConnection'],
        LocalBrokerConnectionSpec.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logLevel: pulumi.decodeOptionalInput(
        map['logLevel'],
        pulumi.decodeString,
      ),
      mqName: pulumi.decodeInput(map['mqName'], pulumi.decodeString),
      mqttBridgeConnectorName: pulumi.decodeOptionalInput(
        map['mqttBridgeConnectorName'],
        pulumi.decodeString,
      ),
      nodeTolerations: pulumi.decodeOptionalObjectInput(
        map['nodeTolerations'],
        NodeTolerations.fromMap,
      ),
      protocol: pulumi.decodeInput(map['protocol'], (value) => value),
      remoteBrokerConnection: pulumi.decodeObjectInput(
        map['remoteBrokerConnection'],
        MqttBridgeRemoteBrokerConnectionSpec.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
