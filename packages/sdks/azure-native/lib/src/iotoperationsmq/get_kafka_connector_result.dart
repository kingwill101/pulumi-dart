// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_image_response.dart';
import 'extended_location_property_response.dart';
import 'kafka_remote_broker_connection_spec_response.dart';
import 'local_broker_connection_spec_response.dart';
import 'node_tolerations_response.dart';
import 'system_data_response.dart';

/// Result data returned by getKafkaConnector.
class GetKafkaConnectorResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The client id prefix of the dynamically generated client ids.
  final String? clientIdPrefix;

  /// Extended Location
  final ExtendedLocationPropertyResponse? extendedLocation;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// The details of KafkaConnector Docker Image.
  final ContainerImageResponse? image;

  /// The number of KafkaConnector pods to spin up.
  final int? instances;

  /// The details for connecting with Remote Kafka Broker.
  final KafkaRemoteBrokerConnectionSpecResponse? kafkaConnection;

  /// The details for connecting with Local Broker.
  final LocalBrokerConnectionSpecResponse? localBrokerConnection;

  /// The geo-location where the resource lives
  final String? location;

  /// The log level of the Bridge Connector instances.
  final String? logLevel;

  /// The name of the resource
  final String? name;

  /// The Node Tolerations for the Bridge Connector pods.
  final NodeTolerationsResponse? nodeTolerations;

  /// The status of the last operation.
  final String? provisioningState;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetKafkaConnectorResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [clientIdPrefix] The client id prefix of the dynamically generated client ids.
  /// [extendedLocation] Extended Location
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [image] The details of KafkaConnector Docker Image.
  /// [instances] The number of KafkaConnector pods to spin up.
  /// [kafkaConnection] The details for connecting with Remote Kafka Broker.
  /// [localBrokerConnection] The details for connecting with Local Broker.
  /// [location] The geo-location where the resource lives
  /// [logLevel] The log level of the Bridge Connector instances.
  /// [name] The name of the resource
  /// [nodeTolerations] The Node Tolerations for the Bridge Connector pods.
  /// [provisioningState] The status of the last operation.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.azureApiVersion,
    this.clientIdPrefix,
    this.extendedLocation,
    this.id,
    this.image,
    this.instances,
    this.kafkaConnection,
    this.localBrokerConnection,
    this.location,
    String? logLevel,
    this.name,
    this.nodeTolerations,
    this.provisioningState,
    this.systemData,
    this.tags,
    this.type,
  }) : logLevel = logLevel ?? 'info';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'clientIdPrefix': ?clientIdPrefix,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'image': ?image?.toMap(),
      'instances': ?instances,
      'kafkaConnection': ?kafkaConnection?.toMap(),
      'localBrokerConnection': ?localBrokerConnection?.toMap(),
      'location': ?location,
      'logLevel': ?logLevel,
      'name': ?name,
      'nodeTolerations': ?nodeTolerations?.toMap(),
      'provisioningState': ?provisioningState,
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
      clientIdPrefix: pulumi.decodeOptional(
        map['clientIdPrefix'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationPropertyResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      image: pulumi.decodeNullableObject(
        map['image'],
        ContainerImageResponse.fromMap,
      ),
      instances: pulumi.decodeOptional(map['instances'], pulumi.decodeInt),
      kafkaConnection: pulumi.decodeNullableObject(
        map['kafkaConnection'],
        KafkaRemoteBrokerConnectionSpecResponse.fromMap,
      ),
      localBrokerConnection: pulumi.decodeNullableObject(
        map['localBrokerConnection'],
        LocalBrokerConnectionSpecResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logLevel: pulumi.decodeOptional(map['logLevel'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeTolerations: pulumi.decodeNullableObject(
        map['nodeTolerations'],
        NodeTolerationsResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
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
