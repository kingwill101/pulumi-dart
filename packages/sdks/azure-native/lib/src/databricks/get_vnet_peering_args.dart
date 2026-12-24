// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databricks_get_vnet_peering_args_doc}
/// Arguments for getVNetPeering.
/// {@endtemplate}
/// {@macro pulumi_databricks_get_vnet_peering_args_doc}
class const GetVNetPeeringArgs({
  /// The name of the workspace vNet peering.
  required final pulumi.Input<String> peeringName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'peeringName': peeringName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peeringName: pulumi.decodeInput(map['peeringName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
