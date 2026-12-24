// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_runtime_data_flow_properties_response.dart';
import 'integration_runtime_vnet_properties_response.dart';

/// The compute resource properties for managed integration runtime.
class const IntegrationRuntimeComputePropertiesResponse({
  /// Data flow properties for managed integration runtime.
  final pulumi.Input<IntegrationRuntimeDataFlowPropertiesResponse?>?
  dataFlowProperties,

  /// The location for managed integration runtime. The supported regions could be found on https://docs.microsoft.com/en-us/azure/data-factory/data-factory-data-movement-activities
  final pulumi.Input<String?>? location,

  /// Maximum parallel executions count per node for managed integration runtime.
  final pulumi.Input<int?>? maxParallelExecutionsPerNode,

  /// The node size requirement to managed integration runtime.
  final pulumi.Input<String?>? nodeSize,

  /// The required number of nodes for managed integration runtime.
  final pulumi.Input<int?>? numberOfNodes,

  /// VNet properties for managed integration runtime.
  final pulumi.Input<IntegrationRuntimeVNetPropertiesResponse?>? vNetProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataFlowProperties':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeDataFlowPropertiesResponse,
            Map<String, dynamic>
          >(dataFlowProperties, (value) => value.toMap()),
      'location': ?location,
      'maxParallelExecutionsPerNode': ?maxParallelExecutionsPerNode,
      'nodeSize': ?nodeSize,
      'numberOfNodes': ?numberOfNodes,
      'vNetProperties':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeVNetPropertiesResponse,
            Map<String, dynamic>
          >(vNetProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFlowProperties: pulumi.decodeOptionalObjectInput(
        map['dataFlowProperties'],
        IntegrationRuntimeDataFlowPropertiesResponse.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maxParallelExecutionsPerNode: pulumi.decodeOptionalInput(
        map['maxParallelExecutionsPerNode'],
        pulumi.decodeInt,
      ),
      nodeSize: pulumi.decodeOptionalInput(
        map['nodeSize'],
        pulumi.decodeString,
      ),
      numberOfNodes: pulumi.decodeOptionalInput(
        map['numberOfNodes'],
        pulumi.decodeInt,
      ),
      vNetProperties: pulumi.decodeOptionalObjectInput(
        map['vNetProperties'],
        IntegrationRuntimeVNetPropertiesResponse.fromMap,
      ),
    );
  }
}
