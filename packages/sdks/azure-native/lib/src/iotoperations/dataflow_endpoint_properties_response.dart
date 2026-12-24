// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_endpoint_data_explorer_response.dart';
import 'dataflow_endpoint_data_lake_storage_response.dart';
import 'dataflow_endpoint_fabric_one_lake_response.dart';
import 'dataflow_endpoint_kafka_response.dart';
import 'dataflow_endpoint_local_storage_response.dart';
import 'dataflow_endpoint_mqtt_response.dart';

/// DataflowEndpoint Resource properties. NOTE - Only one type of endpoint is supported for one Resource
class const DataflowEndpointPropertiesResponse({
  /// Azure Data Explorer endpoint.
  final pulumi.Input<DataflowEndpointDataExplorerResponse?>?
  dataExplorerSettings,

  /// Azure Data Lake endpoint.
  final pulumi.Input<DataflowEndpointDataLakeStorageResponse?>?
  dataLakeStorageSettings,

  /// Endpoint Type.
  required final pulumi.Input<String> endpointType,

  /// Microsoft Fabric endpoint.
  final pulumi.Input<DataflowEndpointFabricOneLakeResponse?>?
  fabricOneLakeSettings,

  /// Kafka endpoint.
  final pulumi.Input<DataflowEndpointKafkaResponse?>? kafkaSettings,

  /// Local persistent volume endpoint.
  final pulumi.Input<DataflowEndpointLocalStorageResponse?>?
  localStorageSettings,

  /// Broker endpoint.
  final pulumi.Input<DataflowEndpointMqttResponse?>? mqttSettings,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataExplorerSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointDataExplorerResponse,
            Map<String, dynamic>
          >(dataExplorerSettings, (value) => value.toMap()),
      'dataLakeStorageSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointDataLakeStorageResponse,
            Map<String, dynamic>
          >(dataLakeStorageSettings, (value) => value.toMap()),
      'endpointType': endpointType,
      'fabricOneLakeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointFabricOneLakeResponse,
            Map<String, dynamic>
          >(fabricOneLakeSettings, (value) => value.toMap()),
      'kafkaSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointKafkaResponse,
            Map<String, dynamic>
          >(kafkaSettings, (value) => value.toMap()),
      'localStorageSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointLocalStorageResponse,
            Map<String, dynamic>
          >(localStorageSettings, (value) => value.toMap()),
      'mqttSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointMqttResponse,
            Map<String, dynamic>
          >(mqttSettings, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataExplorerSettings: pulumi.decodeOptionalObjectInput(
        map['dataExplorerSettings'],
        DataflowEndpointDataExplorerResponse.fromMap,
      ),
      dataLakeStorageSettings: pulumi.decodeOptionalObjectInput(
        map['dataLakeStorageSettings'],
        DataflowEndpointDataLakeStorageResponse.fromMap,
      ),
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      fabricOneLakeSettings: pulumi.decodeOptionalObjectInput(
        map['fabricOneLakeSettings'],
        DataflowEndpointFabricOneLakeResponse.fromMap,
      ),
      kafkaSettings: pulumi.decodeOptionalObjectInput(
        map['kafkaSettings'],
        DataflowEndpointKafkaResponse.fromMap,
      ),
      localStorageSettings: pulumi.decodeOptionalObjectInput(
        map['localStorageSettings'],
        DataflowEndpointLocalStorageResponse.fromMap,
      ),
      mqttSettings: pulumi.decodeOptionalObjectInput(
        map['mqttSettings'],
        DataflowEndpointMqttResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
