// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetwork_get_managed_network_group_args_doc}
/// Arguments for getManagedNetworkGroup.
/// {@endtemplate}
/// {@macro pulumi_managednetwork_get_managed_network_group_args_doc}
class const GetManagedNetworkGroupArgs({
  /// The name of the Managed Network Group.
  required final pulumi.Input<String> managedNetworkGroupName,

  /// The name of the Managed Network.
  required final pulumi.Input<String> managedNetworkName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedNetworkGroupName': managedNetworkGroupName,
      'managedNetworkName': managedNetworkName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedNetworkGroupName: pulumi.decodeInput(
        map['managedNetworkGroupName'],
        pulumi.decodeString,
      ),
      managedNetworkName: pulumi.decodeInput(
        map['managedNetworkName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
