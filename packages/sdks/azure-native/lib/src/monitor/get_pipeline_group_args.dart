// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitor_get_pipeline_group_args_doc}
/// Arguments for getPipelineGroup.
/// {@endtemplate}
/// {@macro pulumi_monitor_get_pipeline_group_args_doc}
class const GetPipelineGroupArgs({
  /// The name of pipeline group. The name is case insensitive.
  required final pulumi.Input<String> pipelineGroupName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pipelineGroupName': pipelineGroupName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pipelineGroupName: pulumi.decodeInput(
        map['pipelineGroupName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
