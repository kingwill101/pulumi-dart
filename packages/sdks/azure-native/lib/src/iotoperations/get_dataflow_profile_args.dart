// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iotoperations_get_dataflow_profile_args_doc}
/// Arguments for getDataflowProfile.
/// {@endtemplate}
/// {@macro pulumi_iotoperations_get_dataflow_profile_args_doc}
class const GetDataflowProfileArgs({
  /// Name of Instance dataflowProfile resource
  required final pulumi.Input<String> dataflowProfileName,

  /// Name of instance.
  required final pulumi.Input<String> instanceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataflowProfileName': dataflowProfileName,
      'instanceName': instanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
