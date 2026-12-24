// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_ip_groups_get_ip_groups_args_doc}
/// Arguments for getIpGroups.
/// {@endtemplate}
/// {@macro pulumi_network_get_ip_groups_get_ip_groups_args_doc}
class const GetIpGroupsArgs({
  /// A substring to match some number of IP Groups.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the IP Groups exist.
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
