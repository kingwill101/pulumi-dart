// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_graph_properties.dart';
import 'extended_location.dart';

/// {@template pulumi_iotoperations_dataflow_graph_args_doc}
/// The set of arguments for DataflowGraph.
/// {@endtemplate}
/// {@macro pulumi_iotoperations_dataflow_graph_args_doc}
class const DataflowGraphArgs({
  /// Name of Instance dataflowEndpoint resource.
  final pulumi.Input<String?>? dataflowGraphName,

  /// Name of Instance dataflowProfile resource
  required final pulumi.Input<String> dataflowProfileName,

  /// Edge location of the resource.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Name of instance.
  required final pulumi.Input<String> instanceName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<DataflowGraphProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataflowGraphName': ?dataflowGraphName,
      'dataflowProfileName': dataflowProfileName,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'instanceName': instanceName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowGraphProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataflowGraphName: pulumi.decodeOptionalInput(
        map['dataflowGraphName'],
        pulumi.decodeString,
      ),
      dataflowProfileName: pulumi.decodeInput(
        map['dataflowProfileName'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DataflowGraphProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
