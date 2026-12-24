// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iotoperations_get_dataflow_graph_args_doc}
/// Arguments for getDataflowGraph.
/// {@endtemplate}
/// {@macro pulumi_iotoperations_get_dataflow_graph_args_doc}
class const GetDataflowGraphArgs({
  /// Name of Instance dataflowEndpoint resource.
  required final pulumi.Input<String> dataflowGraphName,

  /// Name of Instance dataflowProfile resource
  required final pulumi.Input<String> dataflowProfileName,

  /// Name of instance.
  required final pulumi.Input<String> instanceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataflowGraphName': dataflowGraphName,
      'dataflowProfileName': dataflowProfileName,
      'instanceName': instanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataflowGraphName: pulumi.decodeInput(
        map['dataflowGraphName'],
        pulumi.decodeString,
      ),
      dataflowProfileName: pulumi.decodeInput(
        map['dataflowProfileName'],
        pulumi.decodeString,
      ),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
