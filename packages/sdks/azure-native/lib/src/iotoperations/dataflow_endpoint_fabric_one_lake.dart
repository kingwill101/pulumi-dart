// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'batching_configuration.dart';
import 'dataflow_endpoint_fabric_one_lake_authentication.dart';
import 'dataflow_endpoint_fabric_one_lake_names.dart';

/// Microsoft Fabric endpoint properties
class const DataflowEndpointFabricOneLake({
  /// Authentication configuration. NOTE - only one authentication property is allowed per entry.
  required final pulumi.Input<DataflowEndpointFabricOneLakeAuthentication>
  authentication,

  /// Batching configuration.
  final pulumi.Input<BatchingConfiguration?>? batching,

  /// Host of the Microsoft Fabric in the form of https://&lt;host&gt;.fabric.microsoft.com.
  required final pulumi.Input<String> host,

  /// Names of the workspace and lakehouse.
  required final pulumi.Input<DataflowEndpointFabricOneLakeNames> names,

  /// Type of location of the data in the workspace. Can be either tables or files.
  required final pulumi.Input<dynamic> oneLakePathType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            DataflowEndpointFabricOneLakeAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'batching':
          ?pulumi.Input.mapOptionalInputValue<
            BatchingConfiguration,
            Map<String, dynamic>
          >(batching, (value) => value.toMap()),
      'host': host,
      'names':
          pulumi.Input.mapInputValue<
            DataflowEndpointFabricOneLakeNames,
            Map<String, dynamic>
          >(names, (value) => value.toMap()),
      'oneLakePathType': oneLakePathType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        DataflowEndpointFabricOneLakeAuthentication.fromMap,
      ),
      batching: pulumi.decodeOptionalObjectInput(
        map['batching'],
        BatchingConfiguration.fromMap,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      names: pulumi.decodeObjectInput(
        map['names'],
        DataflowEndpointFabricOneLakeNames.fromMap,
      ),
      oneLakePathType: pulumi.decodeInput(
        map['oneLakePathType'],
        (value) => value,
      ),
    );
  }
}
