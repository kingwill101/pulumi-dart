// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_image.dart';
import 'data_lake_target_storage.dart';
import 'extended_location_property.dart';
import 'local_broker_connection_spec.dart';
import 'node_tolerations.dart';

/// {@template pulumi_iotoperationsmq_data_lake_connector_args_doc}
/// The set of arguments for DataLakeConnector.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsmq_data_lake_connector_args_doc}
class const DataLakeConnectorArgs({
  /// Name of MQ dataLakeConnector resource
  final pulumi.Input<String?>? dataLakeConnectorName,

  /// DataLake database format to use.
  required final pulumi.Input<dynamic> databaseFormat,

  /// Extended Location
  required final pulumi.Input<ExtendedLocationProperty> extendedLocation,

  /// The details of DataLakeConnector Docker Image.
  required final pulumi.Input<ContainerImage> image,

  /// The number of DataLakeConnector pods to spin up.
  final pulumi.Input<int?>? instances,

  /// The details for connecting with Local Broker.
  final pulumi.Input<LocalBrokerConnectionSpec?>? localBrokerConnection,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The log level of the DataLake Connector instances.
  final pulumi.Input<String?>? logLevel,

  /// Name of MQ resource
  required final pulumi.Input<String> mqName,

  /// The Node Tolerations for the DataLake Connector pods.
  final pulumi.Input<NodeTolerations?>? nodeTolerations,

  /// The protocol to use for connecting with Brokers.
  required final pulumi.Input<dynamic> protocol,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The protocol to use for connecting with Brokers. NOTE - Enum only storage is supported at at time.
  required final pulumi.Input<DataLakeTargetStorage> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataLakeConnectorName': ?dataLakeConnectorName,
      'databaseFormat': databaseFormat,
      'extendedLocation':
          pulumi.Input.mapInputValue<
            ExtendedLocationProperty,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'image': pulumi.Input.mapInputValue<ContainerImage, Map<String, dynamic>>(
        image,
        (value) => value.toMap(),
      ),
      'instances': ?instances,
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
      'protocol': protocol,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'target':
          pulumi.Input.mapInputValue<
            DataLakeTargetStorage,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataLakeConnectorName: pulumi.decodeOptionalInput(
        map['dataLakeConnectorName'],
        pulumi.decodeString,
      ),
      databaseFormat: pulumi.decodeInput(
        map['databaseFormat'],
        (value) => value,
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocationProperty.fromMap,
      ),
      image: pulumi.decodeObjectInput(map['image'], ContainerImage.fromMap),
      instances: pulumi.decodeOptionalInput(map['instances'], pulumi.decodeInt),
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
      protocol: pulumi.decodeInput(map['protocol'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      target: pulumi.decodeObjectInput(
        map['target'],
        DataLakeTargetStorage.fromMap,
      ),
    );
  }
}
