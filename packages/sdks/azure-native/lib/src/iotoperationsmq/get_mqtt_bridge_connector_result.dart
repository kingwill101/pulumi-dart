// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_image_response.dart';
import 'extended_location_property_response.dart';
import 'local_broker_connection_spec_response.dart';
import 'mqtt_bridge_remote_broker_connection_spec_response.dart';
import 'node_tolerations_response.dart';
import 'system_data_response.dart';

/// Result data returned by getMqttBridgeConnector.
class const GetMqttBridgeConnectorResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The number of instances to deploy for a bridge rollout.
  final int? bridgeInstances,

  /// The client id prefix of the dynamically generated client ids.
  final String? clientIdPrefix,

  /// Extended Location
  final ExtendedLocationPropertyResponse? extendedLocation,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The details of MqttBridge Docker Image.
  final ContainerImageResponse? image,

  /// The details for connecting with Local Broker.
  final LocalBrokerConnectionSpecResponse? localBrokerConnection,

  /// The geo-location where the resource lives
  final String? location,

  /// The log level of the Bridge Connector instances.
  final String? logLevel,

  /// The name of the resource
  final String? name,

  /// The Node Tolerations for the Bridge Connector pods.
  final NodeTolerationsResponse? nodeTolerations,

  /// The protocol to use for connecting with Brokers.
  final String? protocol,

  /// The status of the last operation.
  final String? provisioningState,

  /// The details for connecting with Remote Broker.
  final MqttBridgeRemoteBrokerConnectionSpecResponse? remoteBrokerConnection,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'bridgeInstances': ?bridgeInstances,
      'clientIdPrefix': ?clientIdPrefix,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'image': ?image?.toMap(),
      'localBrokerConnection': ?localBrokerConnection?.toMap(),
      'location': ?location,
      'logLevel': ?logLevel,
      'name': ?name,
      'nodeTolerations': ?nodeTolerations?.toMap(),
      'protocol': ?protocol,
      'provisioningState': ?provisioningState,
      'remoteBrokerConnection': ?remoteBrokerConnection?.toMap(),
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
      bridgeInstances: pulumi.decodeOptional(
        map['bridgeInstances'],
        pulumi.decodeInt,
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
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      remoteBrokerConnection: pulumi.decodeNullableObject(
        map['remoteBrokerConnection'],
        MqttBridgeRemoteBrokerConnectionSpecResponse.fromMap,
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
