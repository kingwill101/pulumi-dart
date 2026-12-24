// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azuredatatransfer_get_flow_profile_args_doc}
/// Arguments for getFlowProfile.
/// {@endtemplate}
/// {@macro pulumi_azuredatatransfer_get_flow_profile_args_doc}
class const GetFlowProfileArgs({
  /// The name of the FlowProfile resource to operate on. Must be 3 to 64 characters long and contain only alphanumeric characters or hyphens.
  required final pulumi.Input<String> flowProfileName,

  /// The name of the pipeline on which to operate.
  required final pulumi.Input<String> pipelineName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'flowProfileName': flowProfileName,
      'pipelineName': pipelineName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flowProfileName: pulumi.decodeInput(
        map['flowProfileName'],
        pulumi.decodeString,
      ),
      pipelineName: pulumi.decodeInput(
        map['pipelineName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
