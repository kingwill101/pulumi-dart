// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_virtual_cluster_args_doc}
/// Arguments for getVirtualCluster.
/// {@endtemplate}
/// {@macro pulumi_sql_get_virtual_cluster_args_doc}
class const GetVirtualClusterArgs({
  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the virtual cluster.
  required final pulumi.Input<String> virtualClusterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'virtualClusterName': virtualClusterName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualClusterName: pulumi.decodeInput(
        map['virtualClusterName'],
        pulumi.decodeString,
      ),
    );
  }
}
