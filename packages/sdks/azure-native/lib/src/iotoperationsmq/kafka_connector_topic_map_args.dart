// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_property.dart';
import 'kafka_routes.dart';
import 'kafka_topic_map_batching.dart';

/// {@template pulumi_iotoperationsmq_kafka_connector_topic_map_args_doc}
/// The set of arguments for KafkaConnectorTopicMap.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsmq_kafka_connector_topic_map_args_doc}
class KafkaConnectorTopicMapArgs {
  /// The batching settings for kafka messages.
  final pulumi.Input<KafkaTopicMapBatching?>? batching;

  /// The compression to use for kafka messages.
  final pulumi.Input<dynamic>? compression;

  /// The flag to copy Mqtt properties.
  final pulumi.Input<String?>? copyMqttProperties;

  /// Extended Location
  final pulumi.Input<ExtendedLocationProperty> extendedLocation;

  /// Name of MQ kafkaConnector resource
  final pulumi.Input<String> kafkaConnectorName;

  /// The kafkaConnector CRD it refers to.
  final pulumi.Input<String> kafkaConnectorRef;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// Name of MQ resource
  final pulumi.Input<String> mqName;

  /// The partition to use for Kafka.
  final pulumi.Input<String?>? partitionKeyProperty;

  /// The partition strategy to use for Kafka.
  final pulumi.Input<dynamic>? partitionStrategy;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// The route details for Kafka connector.
  final pulumi.Input<List<KafkaRoutes>> routes;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Name of MQ kafka/topicMap resource
  final pulumi.Input<String?>? topicMapName;

  /// Creates a new [KafkaConnectorTopicMapArgs].
  /// [batching] The batching settings for kafka messages.
  /// [compression] The compression to use for kafka messages.
  /// [copyMqttProperties] The flag to copy Mqtt properties.
  /// [extendedLocation] Extended Location
  /// [kafkaConnectorName] Name of MQ kafkaConnector resource
  /// [kafkaConnectorRef] The kafkaConnector CRD it refers to.
  /// [location] The geo-location where the resource lives
  /// [mqName] Name of MQ resource
  /// [partitionKeyProperty] The partition to use for Kafka.
  /// [partitionStrategy] The partition strategy to use for Kafka.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [routes] The route details for Kafka connector.
  /// [tags] Resource tags.
  /// [topicMapName] Name of MQ kafka/topicMap resource
  new({
    this.batching,
    pulumi.Input<dynamic>? compression,
    this.copyMqttProperties,
    required this.extendedLocation,
    required this.kafkaConnectorName,
    required this.kafkaConnectorRef,
    this.location,
    required this.mqName,
    this.partitionKeyProperty,
    pulumi.Input<dynamic>? partitionStrategy,
    required this.resourceGroupName,
    required this.routes,
    this.tags,
    this.topicMapName,
  }) : compression = compression ?? pulumi.Input.fromValue('none'),
       partitionStrategy =
           partitionStrategy ?? pulumi.Input.fromValue('default');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batching':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaTopicMapBatching,
            Map<String, dynamic>
          >(batching, (value) => value.toMap()),
      'compression': ?compression,
      'copyMqttProperties': ?copyMqttProperties,
      'extendedLocation':
          pulumi.Input.mapInputValue<
            ExtendedLocationProperty,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'kafkaConnectorName': kafkaConnectorName,
      'kafkaConnectorRef': kafkaConnectorRef,
      'location': ?location,
      'mqName': mqName,
      'partitionKeyProperty': ?partitionKeyProperty,
      'partitionStrategy': ?partitionStrategy,
      'resourceGroupName': resourceGroupName,
      'routes':
          pulumi.Input.mapInputValue<
            List<KafkaRoutes>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<KafkaRoutes, Map<String, dynamic>>(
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
      batching: pulumi.decodeOptionalObjectInput(
        map['batching'],
        KafkaTopicMapBatching.fromMap,
      ),
      compression: pulumi.decodeOptionalInput(
        map['compression'],
        (value) => value,
      ),
      copyMqttProperties: pulumi.decodeOptionalInput(
        map['copyMqttProperties'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocationProperty.fromMap,
      ),
      kafkaConnectorName: pulumi.decodeInput(
        map['kafkaConnectorName'],
        pulumi.decodeString,
      ),
      kafkaConnectorRef: pulumi.decodeInput(
        map['kafkaConnectorRef'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mqName: pulumi.decodeInput(map['mqName'], pulumi.decodeString),
      partitionKeyProperty: pulumi.decodeOptionalInput(
        map['partitionKeyProperty'],
        pulumi.decodeString,
      ),
      partitionStrategy: pulumi.decodeOptionalInput(
        map['partitionStrategy'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, KafkaRoutes.fromMap),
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
