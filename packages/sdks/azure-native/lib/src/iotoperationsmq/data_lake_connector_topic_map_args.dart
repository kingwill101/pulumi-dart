// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_lake_connector_map.dart';
import 'extended_location_property.dart';

/// {@template pulumi_iotoperationsmq_data_lake_connector_topic_map_args_doc}
/// The set of arguments for DataLakeConnectorTopicMap.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsmq_data_lake_connector_topic_map_args_doc}
class const DataLakeConnectorTopicMapArgs({
  /// Name of MQ dataLakeConnector resource
  required final pulumi.Input<String> dataLakeConnectorName,

  /// DataLake Connector CRD to use.
  required final pulumi.Input<String> dataLakeConnectorRef,

  /// Extended Location
  required final pulumi.Input<ExtendedLocationProperty> extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// TopicMap for DataLake connector.
  required final pulumi.Input<DataLakeConnectorMap> mapping,

  /// Name of MQ resource
  required final pulumi.Input<String> mqName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name of MQ dataLakeConnector/topicMap resource
  final pulumi.Input<String?>? topicMapName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataLakeConnectorName': dataLakeConnectorName,
      'dataLakeConnectorRef': dataLakeConnectorRef,
      'extendedLocation':
          pulumi.Input.mapInputValue<
            ExtendedLocationProperty,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'location': ?location,
      'mapping':
          pulumi.Input.mapInputValue<
            DataLakeConnectorMap,
            Map<String, dynamic>
          >(mapping, (value) => value.toMap()),
      'mqName': mqName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'topicMapName': ?topicMapName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataLakeConnectorName: pulumi.decodeInput(
        map['dataLakeConnectorName'],
        pulumi.decodeString,
      ),
      dataLakeConnectorRef: pulumi.decodeInput(
        map['dataLakeConnectorRef'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocationProperty.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mapping: pulumi.decodeObjectInput(
        map['mapping'],
        DataLakeConnectorMap.fromMap,
      ),
      mqName: pulumi.decodeInput(map['mqName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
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
