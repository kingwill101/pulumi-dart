// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_endpoint_data_explorer.dart';
import 'dataflow_endpoint_data_lake_storage.dart';
import 'dataflow_endpoint_fabric_one_lake.dart';
import 'dataflow_endpoint_kafka.dart';
import 'dataflow_endpoint_local_storage.dart';
import 'dataflow_endpoint_mqtt.dart';

/// DataflowEndpoint Resource properties. NOTE - Only one type of endpoint is supported for one Resource
class const DataflowEndpointProperties({
  /// Azure Data Explorer endpoint.
  final pulumi.Input<DataflowEndpointDataExplorer?>? dataExplorerSettings,

  /// Azure Data Lake endpoint.
  final pulumi.Input<DataflowEndpointDataLakeStorage?>? dataLakeStorageSettings,

  /// Endpoint Type.
  required final pulumi.Input<dynamic> endpointType,

  /// Microsoft Fabric endpoint.
  final pulumi.Input<DataflowEndpointFabricOneLake?>? fabricOneLakeSettings,

  /// Kafka endpoint.
  final pulumi.Input<DataflowEndpointKafka?>? kafkaSettings,

  /// Local persistent volume endpoint.
  final pulumi.Input<DataflowEndpointLocalStorage?>? localStorageSettings,

  /// Broker endpoint.
  final pulumi.Input<DataflowEndpointMqtt?>? mqttSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataExplorerSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointDataExplorer,
            Map<String, dynamic>
          >(dataExplorerSettings, (value) => value.toMap()),
      'dataLakeStorageSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointDataLakeStorage,
            Map<String, dynamic>
          >(dataLakeStorageSettings, (value) => value.toMap()),
      'endpointType': endpointType,
      'fabricOneLakeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointFabricOneLake,
            Map<String, dynamic>
          >(fabricOneLakeSettings, (value) => value.toMap()),
      'kafkaSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointKafka,
            Map<String, dynamic>
          >(kafkaSettings, (value) => value.toMap()),
      'localStorageSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointLocalStorage,
            Map<String, dynamic>
          >(localStorageSettings, (value) => value.toMap()),
      'mqttSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointMqtt,
            Map<String, dynamic>
          >(mqttSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataExplorerSettings: pulumi.decodeOptionalObjectInput(
        map['dataExplorerSettings'],
        DataflowEndpointDataExplorer.fromMap,
      ),
      dataLakeStorageSettings: pulumi.decodeOptionalObjectInput(
        map['dataLakeStorageSettings'],
        DataflowEndpointDataLakeStorage.fromMap,
      ),
      endpointType: pulumi.decodeInput(map['endpointType'], (value) => value),
      fabricOneLakeSettings: pulumi.decodeOptionalObjectInput(
        map['fabricOneLakeSettings'],
        DataflowEndpointFabricOneLake.fromMap,
      ),
      kafkaSettings: pulumi.decodeOptionalObjectInput(
        map['kafkaSettings'],
        DataflowEndpointKafka.fromMap,
      ),
      localStorageSettings: pulumi.decodeOptionalObjectInput(
        map['localStorageSettings'],
        DataflowEndpointLocalStorage.fromMap,
      ),
      mqttSettings: pulumi.decodeOptionalObjectInput(
        map['mqttSettings'],
        DataflowEndpointMqtt.fromMap,
      ),
    );
  }
}
