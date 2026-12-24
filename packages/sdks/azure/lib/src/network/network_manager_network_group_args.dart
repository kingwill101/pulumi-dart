// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_network_manager_network_group_network_manager_network_group_args_doc}
/// The set of arguments for NetworkManagerNetworkGroup.
/// {@endtemplate}
/// {@macro pulumi_network_network_manager_network_group_network_manager_network_group_args_doc}
class const NetworkManagerNetworkGroupArgs({
  /// A description of the Network Manager Network Group.
  final pulumi.Input<String?>? description,

  /// The member type for the network group. Possible values are `Subnet` and `VirtualNetwork`. Defaults to `VirtualNetwork`.
  ///
  /// &gt; **Note:** `memberType` can be set to `Subnet` only if the parent Network Manager has `Routing` included in its `scopeAccesses`.
  final pulumi.Input<String?>? memberType,

  /// Specifies the name which should be used for this Network Manager Network Group. Changing this forces a new Network Manager Network Group to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the Network Manager. Changing this forces a new Network Manager Network Group to be created.
  required final pulumi.Input<String> networkManagerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'memberType': ?memberType,
      'name': ?name,
      'networkManagerId': networkManagerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      memberType: pulumi.decodeOptionalInput(
        map['memberType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkManagerId: pulumi.decodeInput(
        map['networkManagerId'],
        pulumi.decodeString,
      ),
    );
  }
}
