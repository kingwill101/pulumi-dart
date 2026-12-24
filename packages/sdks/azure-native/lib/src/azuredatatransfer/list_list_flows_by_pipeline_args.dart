// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azuredatatransfer_list_list_flows_by_pipeline_args_doc}
/// Arguments for listListFlowsByPipeline.
/// {@endtemplate}
/// {@macro pulumi_azuredatatransfer_list_list_flows_by_pipeline_args_doc}
class const ListListFlowsByPipelineArgs({
  /// The name of the pipeline on which to operate.
  required final pulumi.Input<String> pipelineName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Connection ID to target
  final pulumi.Input<List<String>?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pipelineName': pipelineName,
      'resourceGroupName': resourceGroupName,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pipelineName: pulumi.decodeInput(
        map['pipelineName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(
        map['value'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
