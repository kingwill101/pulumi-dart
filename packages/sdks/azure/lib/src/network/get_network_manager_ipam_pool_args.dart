// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_network_manager_ipam_pool_get_network_manager_ipam_pool_args_doc}
/// Arguments for getNetworkManagerIpamPool.
/// {@endtemplate}
/// {@macro pulumi_network_get_network_manager_ipam_pool_get_network_manager_ipam_pool_args_doc}
class const GetNetworkManagerIpamPoolArgs({
  /// The name of this Network Manager IPAM Pool.
  required final pulumi.Input<String> name,

  /// The ID of the parent Network Manager.
  required final pulumi.Input<String> networkManagerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'networkManagerId': networkManagerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkManagerId: pulumi.decodeInput(
        map['networkManagerId'],
        pulumi.decodeString,
      ),
    );
  }
}
