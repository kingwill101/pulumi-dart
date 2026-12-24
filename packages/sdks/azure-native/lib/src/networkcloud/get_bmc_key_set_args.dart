// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkcloud_get_bmc_key_set_args_doc}
/// Arguments for getBmcKeySet.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_get_bmc_key_set_args_doc}
class const GetBmcKeySetArgs({
  /// The name of the baseboard management controller key set.
  required final pulumi.Input<String> bmcKeySetName,

  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bmcKeySetName': bmcKeySetName,
      'clusterName': clusterName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bmcKeySetName: pulumi.decodeInput(
        map['bmcKeySetName'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
