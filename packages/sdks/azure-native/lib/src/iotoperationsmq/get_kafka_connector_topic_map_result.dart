// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_property_response.dart';
import 'kafka_routes_response.dart';
import 'kafka_topic_map_batching_response.dart';
import 'system_data_response.dart';

/// Result data returned by getKafkaConnectorTopicMap.
class GetKafkaConnectorTopicMapResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The batching settings for kafka messages.
  final KafkaTopicMapBatchingResponse? batching;

  /// The compression to use for kafka messages.
  final String? compression;

  /// The flag to copy Mqtt properties.
  final String? copyMqttProperties;

  /// Extended Location
  final ExtendedLocationPropertyResponse? extendedLocation;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// The kafkaConnector CRD it refers to.
  final String? kafkaConnectorRef;

  /// The geo-location where the resource lives
  final String? location;

  /// The name of the resource
  final String? name;

  /// The partition to use for Kafka.
  final String? partitionKeyProperty;

  /// The partition strategy to use for Kafka.
  final String? partitionStrategy;

  /// The status of the last operation.
  final String? provisioningState;

  /// The route details for Kafka connector.
  final List<KafkaRoutesResponse>? routes;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetKafkaConnectorTopicMapResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [batching] The batching settings for kafka messages.
  /// [compression] The compression to use for kafka messages.
  /// [copyMqttProperties] The flag to copy Mqtt properties.
  /// [extendedLocation] Extended Location
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [kafkaConnectorRef] The kafkaConnector CRD it refers to.
  /// [location] The geo-location where the resource lives
  /// [name] The name of the resource
  /// [partitionKeyProperty] The partition to use for Kafka.
  /// [partitionStrategy] The partition strategy to use for Kafka.
  /// [provisioningState] The status of the last operation.
  /// [routes] The route details for Kafka connector.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.azureApiVersion,
    this.batching,
    String? compression,
    this.copyMqttProperties,
    this.extendedLocation,
    this.id,
    this.kafkaConnectorRef,
    this.location,
    this.name,
    this.partitionKeyProperty,
    String? partitionStrategy,
    this.provisioningState,
    this.routes,
    this.systemData,
    this.tags,
    this.type,
  }) : compression = compression ?? 'none',
       partitionStrategy = partitionStrategy ?? 'default';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'batching': ?batching?.toMap(),
      'compression': ?compression,
      'copyMqttProperties': ?copyMqttProperties,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'kafkaConnectorRef': ?kafkaConnectorRef,
      'location': ?location,
      'name': ?name,
      'partitionKeyProperty': ?partitionKeyProperty,
      'partitionStrategy': ?partitionStrategy,
      'provisioningState': ?provisioningState,
      'routes': ?switch (routes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<KafkaRoutesResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      batching: pulumi.decodeNullableObject(
        map['batching'],
        KafkaTopicMapBatchingResponse.fromMap,
      ),
      compression: pulumi.decodeOptional(
        map['compression'],
        pulumi.decodeString,
      ),
      copyMqttProperties: pulumi.decodeOptional(
        map['copyMqttProperties'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationPropertyResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kafkaConnectorRef: pulumi.decodeOptional(
        map['kafkaConnectorRef'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partitionKeyProperty: pulumi.decodeOptional(
        map['partitionKeyProperty'],
        pulumi.decodeString,
      ),
      partitionStrategy: pulumi.decodeOptional(
        map['partitionStrategy'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeOptional(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, KafkaRoutesResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
