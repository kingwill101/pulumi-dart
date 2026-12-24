// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'batching_configuration_response.dart';
import 'dataflow_endpoint_fabric_one_lake_authentication_response.dart';
import 'dataflow_endpoint_fabric_one_lake_names_response.dart';

/// Microsoft Fabric endpoint properties
class const DataflowEndpointFabricOneLakeResponse({
  /// Authentication configuration. NOTE - only one authentication property is allowed per entry.
  required final pulumi.Input<
    DataflowEndpointFabricOneLakeAuthenticationResponse
  >
  authentication,

  /// Batching configuration.
  final pulumi.Input<BatchingConfigurationResponse?>? batching,

  /// Host of the Microsoft Fabric in the form of https://&lt;host&gt;.fabric.microsoft.com.
  required final pulumi.Input<String> host,

  /// Names of the workspace and lakehouse.
  required final pulumi.Input<DataflowEndpointFabricOneLakeNamesResponse> names,

  /// Type of location of the data in the workspace. Can be either tables or files.
  required final pulumi.Input<String> oneLakePathType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            DataflowEndpointFabricOneLakeAuthenticationResponse,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'batching':
          ?pulumi.Input.mapOptionalInputValue<
            BatchingConfigurationResponse,
            Map<String, dynamic>
          >(batching, (value) => value.toMap()),
      'host': host,
      'names':
          pulumi.Input.mapInputValue<
            DataflowEndpointFabricOneLakeNamesResponse,
            Map<String, dynamic>
          >(names, (value) => value.toMap()),
      'oneLakePathType': oneLakePathType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        DataflowEndpointFabricOneLakeAuthenticationResponse.fromMap,
      ),
      batching: pulumi.decodeOptionalObjectInput(
        map['batching'],
        BatchingConfigurationResponse.fromMap,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      names: pulumi.decodeObjectInput(
        map['names'],
        DataflowEndpointFabricOneLakeNamesResponse.fromMap,
      ),
      oneLakePathType: pulumi.decodeInput(
        map['oneLakePathType'],
        pulumi.decodeString,
      ),
    );
  }
}
