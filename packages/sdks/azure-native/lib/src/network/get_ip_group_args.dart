// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_ip_group_args_doc}
/// Arguments for getIpGroup.
/// {@endtemplate}
/// {@macro pulumi_network_get_ip_group_args_doc}
class const GetIpGroupArgs({
  /// Expands resourceIds (of Firewalls/Network Security Groups etc.) back referenced by the IpGroups resource.
  final pulumi.Input<String?>? expand,

  /// The name of the ipGroups.
  required final pulumi.Input<String> ipGroupsName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'ipGroupsName': ipGroupsName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      ipGroupsName: pulumi.decodeInput(
        map['ipGroupsName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
