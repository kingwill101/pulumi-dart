// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_get_edge_action_execution_filter_args_doc}
/// Arguments for getEdgeActionExecutionFilter.
/// {@endtemplate}
/// {@macro pulumi_cdn_get_edge_action_execution_filter_args_doc}
class const GetEdgeActionExecutionFilterArgs({
  /// The name of the Edge Action
  required final pulumi.Input<String> edgeActionName,

  /// The name of the execution filter
  required final pulumi.Input<String> executionFilter,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeActionName': edgeActionName,
      'executionFilter': executionFilter,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeActionName: pulumi.decodeInput(
        map['edgeActionName'],
        pulumi.decodeString,
      ),
      executionFilter: pulumi.decodeInput(
        map['executionFilter'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
