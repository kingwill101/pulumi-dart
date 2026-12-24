// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_network_manager_network_group_get_network_manager_network_group_args_doc}
/// Arguments for getNetworkManagerNetworkGroup.
/// {@endtemplate}
/// {@macro pulumi_network_get_network_manager_network_group_get_network_manager_network_group_args_doc}
class const GetNetworkManagerNetworkGroupArgs({
  /// Specifies the name of the Network Manager Network Group.
  required final pulumi.Input<String> name,

  /// Specifies the ID of the Network Manager.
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
