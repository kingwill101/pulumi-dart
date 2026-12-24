// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_management_lock_at_resource_group_level_args_doc}
/// Arguments for getManagementLockAtResourceGroupLevel.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_management_lock_at_resource_group_level_args_doc}
class const GetManagementLockAtResourceGroupLevelArgs({
  /// The name of the lock to get.
  required final pulumi.Input<String> lockName,

  /// The name of the locked resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lockName': lockName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lockName: pulumi.decodeInput(map['lockName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
