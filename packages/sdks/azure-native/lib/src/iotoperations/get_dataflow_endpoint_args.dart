// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iotoperations_get_dataflow_endpoint_args_doc}
/// Arguments for getDataflowEndpoint.
/// {@endtemplate}
/// {@macro pulumi_iotoperations_get_dataflow_endpoint_args_doc}
class const GetDataflowEndpointArgs({
  /// Name of Instance dataflowEndpoint resource
  required final pulumi.Input<String> dataflowEndpointName,

  /// Name of instance.
  required final pulumi.Input<String> instanceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataflowEndpointName': dataflowEndpointName,
      'instanceName': instanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataflowEndpointName: pulumi.decodeInput(
        map['dataflowEndpointName'],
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
