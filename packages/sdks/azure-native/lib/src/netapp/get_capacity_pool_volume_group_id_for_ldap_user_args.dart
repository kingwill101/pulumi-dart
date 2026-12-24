// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_get_capacity_pool_volume_group_id_for_ldap_user_args_doc}
/// Arguments for getCapacityPoolVolumeGroupIdForLdapUser.
/// {@endtemplate}
/// {@macro pulumi_netapp_get_capacity_pool_volume_group_id_for_ldap_user_args_doc}
class const GetCapacityPoolVolumeGroupIdForLdapUserArgs({
  /// The name of the NetApp account
  required final pulumi.Input<String> accountName,

  /// The name of the capacity pool
  required final pulumi.Input<String> poolName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// username is required to fetch the group to which user is part of
  required final pulumi.Input<String> username,

  /// The name of the volume
  required final pulumi.Input<String> volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'poolName': poolName,
      'resourceGroupName': resourceGroupName,
      'username': username,
      'volumeName': volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
      volumeName: pulumi.decodeInput(map['volumeName'], pulumi.decodeString),
    );
  }
}
