// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iotoperations_get_dataflow_args_doc}
/// Arguments for getDataflow.
/// {@endtemplate}
/// {@macro pulumi_iotoperations_get_dataflow_args_doc}
class const GetDataflowArgs({
  /// Name of Instance dataflowProfile dataflow resource
  required final pulumi.Input<String> dataflowName,

  /// Name of Instance dataflowProfile resource
  required final pulumi.Input<String> dataflowProfileName,

  /// Name of instance.
  required final pulumi.Input<String> instanceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataflowName': dataflowName,
      'dataflowProfileName': dataflowProfileName,
      'instanceName': instanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataflowName: pulumi.decodeInput(
        map['dataflowName'],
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
