// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_image.dart';
import 'extended_location_property.dart';
import 'kafka_remote_broker_connection_spec.dart';
import 'local_broker_connection_spec.dart';
import 'node_tolerations.dart';

/// {@template pulumi_iotoperationsmq_kafka_connector_args_doc}
/// The set of arguments for KafkaConnector.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsmq_kafka_connector_args_doc}
class KafkaConnectorArgs {
  /// The client id prefix of the dynamically generated client ids.
  final pulumi.Input<String?>? clientIdPrefix;

  /// Extended Location
  final pulumi.Input<ExtendedLocationProperty> extendedLocation;

  /// The details of KafkaConnector Docker Image.
  final pulumi.Input<ContainerImage?>? image;

  /// The number of KafkaConnector pods to spin up.
  final pulumi.Input<int?>? instances;

  /// The details for connecting with Remote Kafka Broker.
  final pulumi.Input<KafkaRemoteBrokerConnectionSpec> kafkaConnection;

  /// Name of MQ kafkaConnector resource
  final pulumi.Input<String?>? kafkaConnectorName;

  /// The details for connecting with Local Broker.
  final pulumi.Input<LocalBrokerConnectionSpec?>? localBrokerConnection;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// The log level of the Bridge Connector instances.
  final pulumi.Input<String?>? logLevel;

  /// Name of MQ resource
  final pulumi.Input<String> mqName;

  /// The Node Tolerations for the Bridge Connector pods.
  final pulumi.Input<NodeTolerations?>? nodeTolerations;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [KafkaConnectorArgs].
  /// [clientIdPrefix] The client id prefix of the dynamically generated client ids.
  /// [extendedLocation] Extended Location
  /// [image] The details of KafkaConnector Docker Image.
  /// [instances] The number of KafkaConnector pods to spin up.
  /// [kafkaConnection] The details for connecting with Remote Kafka Broker.
  /// [kafkaConnectorName] Name of MQ kafkaConnector resource
  /// [localBrokerConnection] The details for connecting with Local Broker.
  /// [location] The geo-location where the resource lives
  /// [logLevel] The log level of the Bridge Connector instances.
  /// [mqName] Name of MQ resource
  /// [nodeTolerations] The Node Tolerations for the Bridge Connector pods.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [tags] Resource tags.
  new({
    this.clientIdPrefix,
    required this.extendedLocation,
    this.image,
    this.instances,
    required this.kafkaConnection,
    this.kafkaConnectorName,
    this.localBrokerConnection,
    this.location,
    pulumi.Input<String?>? logLevel,
    required this.mqName,
    this.nodeTolerations,
    required this.resourceGroupName,
    this.tags,
  }) : logLevel = logLevel ?? pulumi.Input.fromValue('info');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientIdPrefix': ?clientIdPrefix,
      'extendedLocation':
          pulumi.Input.mapInputValue<
            ExtendedLocationProperty,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'instances': ?instances,
      'kafkaConnection':
          pulumi.Input.mapInputValue<
            KafkaRemoteBrokerConnectionSpec,
            Map<String, dynamic>
          >(kafkaConnection, (value) => value.toMap()),
      'kafkaConnectorName': ?kafkaConnectorName,
      'localBrokerConnection':
          ?pulumi.Input.mapOptionalInputValue<
            LocalBrokerConnectionSpec,
            Map<String, dynamic>
          >(localBrokerConnection, (value) => value.toMap()),
      'location': ?location,
      'logLevel': ?logLevel,
      'mqName': mqName,
      'nodeTolerations':
          ?pulumi.Input.mapOptionalInputValue<
            NodeTolerations,
            Map<String, dynamic>
          >(nodeTolerations, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientIdPrefix: pulumi.decodeOptionalInput(
        map['clientIdPrefix'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocationProperty.fromMap,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        ContainerImage.fromMap,
      ),
      instances: pulumi.decodeOptionalInput(map['instances'], pulumi.decodeInt),
      kafkaConnection: pulumi.decodeObjectInput(
        map['kafkaConnection'],
        KafkaRemoteBrokerConnectionSpec.fromMap,
      ),
      kafkaConnectorName: pulumi.decodeOptionalInput(
        map['kafkaConnectorName'],
        pulumi.decodeString,
      ),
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
      nodeTolerations: pulumi.decodeOptionalObjectInput(
        map['nodeTolerations'],
        NodeTolerations.fromMap,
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
