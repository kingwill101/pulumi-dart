// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vmwarecloudsimple_get_dedicated_cloud_node_args_doc}
/// Arguments for getDedicatedCloudNode.
/// {@endtemplate}
/// {@macro pulumi_vmwarecloudsimple_get_dedicated_cloud_node_args_doc}
class const GetDedicatedCloudNodeArgs({
  /// dedicated cloud node name
  required final pulumi.Input<String> dedicatedCloudNodeName,

  /// The name of the resource group
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dedicatedCloudNodeName': dedicatedCloudNodeName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dedicatedCloudNodeName: pulumi.decodeInput(
        map['dedicatedCloudNodeName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
