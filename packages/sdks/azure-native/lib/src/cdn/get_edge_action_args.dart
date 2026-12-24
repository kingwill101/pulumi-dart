// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_get_edge_action_args_doc}
/// Arguments for getEdgeAction.
/// {@endtemplate}
/// {@macro pulumi_cdn_get_edge_action_args_doc}
class const GetEdgeActionArgs({
  /// The name of the Edge Action
  required final pulumi.Input<String> edgeActionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeActionName': edgeActionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeActionName: pulumi.decodeInput(
        map['edgeActionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
