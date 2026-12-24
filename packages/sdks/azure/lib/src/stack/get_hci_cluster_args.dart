// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_stack_get_hci_cluster_get_hci_cluster_args_doc}
/// Arguments for getHciCluster.
/// {@endtemplate}
/// {@macro pulumi_stack_get_hci_cluster_get_hci_cluster_args_doc}
class const GetHciClusterArgs({
  /// The name of the Azure Stack HCI Cluster.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Azure Stack HCI Cluster exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
